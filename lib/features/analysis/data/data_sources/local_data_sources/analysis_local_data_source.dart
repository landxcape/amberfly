import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_budget_calculator.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_projection_calculator.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_series_calculator.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_tags_bills_calculator.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';

abstract interface class AnalysisLocalDataSource {
  Future<AnalysisSnapshot> getSnapshot({required PeriodRange range});
}

class AnalysisLocalDataSourceImpl implements AnalysisLocalDataSource {
  AnalysisLocalDataSourceImpl(
    this._db, {
    DateTime Function()? nowProvider,
  }) : _nowProvider = nowProvider ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _nowProvider;

  static const String uncategorizedId = analysisUncategorizedId;
  static const int _snapshotCacheCap = 24;

  String? _cachedFingerprint;
  _CachedDbRows? _cachedRows;
  final Map<String, AnalysisSnapshot> _snapshotCache = <String, AnalysisSnapshot>{};

  Future<String> _readDbFingerprint() async {
    final row = await _db.customSelect(
      'SELECT '
      '(SELECT COUNT(*) FROM transactions WHERE is_deleted = 0) AS tx_c, '
      '(SELECT COALESCE(MAX(updated_at), 0) FROM transactions) AS tx_u, '
      '(SELECT COUNT(*) FROM accounts) AS ac_c, '
      "(SELECT COALESCE(MAX(updated_at), '') FROM accounts) AS ac_u, "
      '(SELECT COALESCE(SUM(current_balance_minor), 0) FROM accounts) AS ac_b, '
      '(SELECT COUNT(*) FROM budgets) AS bg_c, '
      "(SELECT COALESCE(MAX(updated_at), '') FROM budgets) AS bg_u, "
      '(SELECT COUNT(*) FROM budget_limits) AS bl_c, '
      "(SELECT COALESCE(MAX(updated_at), '') FROM budget_limits) AS bl_u, "
      '(SELECT COUNT(*) FROM bills) AS bi_c, '
      "(SELECT COALESCE(MAX(updated_at), '') FROM bills) AS bi_u, "
      '(SELECT COUNT(*) FROM currencies) AS cu_c, '
      "(SELECT COALESCE(MAX(updated_at), '') FROM currencies) AS cu_u",
    ).getSingle();
    return '${row.read<int>('tx_c')}:${row.read<int>('tx_u')}|'
        '${row.read<int>('ac_c')}:${row.read<String>('ac_u')}:${row.read<int>('ac_b')}|'
        '${row.read<int>('bg_c')}:${row.read<String>('bg_u')}|'
        '${row.read<int>('bl_c')}:${row.read<String>('bl_u')}|'
        '${row.read<int>('bi_c')}:${row.read<String>('bi_u')}|'
        '${row.read<int>('cu_c')}:${row.read<String>('cu_u')}';
  }

  @override
  Future<AnalysisSnapshot> getSnapshot({required PeriodRange range}) async {
    final now = _nowProvider();
    final fingerprint = await _readDbFingerprint();
    if (_cachedFingerprint != fingerprint || _cachedRows == null) {
      final results = await Future.wait<Object>([
        _db.select(_db.currencies).get(),
        _db.select(_db.accounts).get(),
        (_db.select(_db.transactions)..where((t) => t.isDeleted.equals(false))).get(),
        _db.select(_db.budgets).get(),
        _db.select(_db.budgetLimits).get(),
        _db.select(_db.bills).get(),
      ]);
      _cachedFingerprint = fingerprint;
      _cachedRows = _CachedDbRows(
        currencies: results[0] as List<Currency>,
        accounts: results[1] as List<Account>,
        transactions: results[2] as List<Transaction>,
        budgets: results[3] as List<Budget>,
        budgetLimits: results[4] as List<BudgetLimit>,
        bills: results[5] as List<Bill>,
      );
      _snapshotCache.clear();
    }

    final todayKey = '${now.year}-${now.month}-${now.day}';
    final cacheKey =
        '${range.mode.name}|${range.start?.millisecondsSinceEpoch}|${range.endExclusive?.millisecondsSinceEpoch}|$todayKey';
    final cached = _snapshotCache[cacheKey];
    if (cached != null) return cached;

    final rows = _cachedRows!;
    final snapshot = computeSnapshot(
      range: range,
      transactions: rows.transactions,
      accounts: rows.accounts,
      currencies: rows.currencies,
      budgets: rows.budgets,
      budgetLimits: rows.budgetLimits,
      bills: rows.bills,
      now: now,
    );
    if (_snapshotCache.length >= _snapshotCacheCap) {
      _snapshotCache.remove(_snapshotCache.keys.first);
    }
    _snapshotCache[cacheKey] = snapshot;
    return snapshot;
  }

  /// Pure integer minor-unit computation from cached Drift rows.
  /// Excludes soft-deleted transactions, transfers, opening balances,
  /// reconciliations, and foreign-currency rows lacking `pcAmountMinor`.
  static AnalysisSnapshot computeSnapshot({
    required PeriodRange range,
    required List<Transaction> transactions,
    required List<Account> accounts,
    required List<Currency> currencies,
    required DateTime now,
    List<Budget> budgets = const <Budget>[],
    List<BudgetLimit> budgetLimits = const <BudgetLimit>[],
    List<Bill> bills = const <Bill>[],
  }) {
    final primary = resolveAnalysisPrimaryCurrency(currencies, transactions);
    final activeTransactions = transactions.where((t) => !t.isDeleted).toList(growable: false);

    final periodExpenses = <AnalysisResolvedTx>[];
    final periodIncomes = <AnalysisResolvedTx>[];

    var periodExpenseMinor = 0;
    var periodIncomeMinor = 0;
    var prevExpenseMinor = 0;
    var prevIncomeMinor = 0;
    final prevExpenseByCategory = <String, int>{};
    final prevIncomeByCategory = <String, int>{};
    AnalysisResolvedTx? biggestExpense;
    DateTime? earliestPeriodTx;
    DateTime? latestPeriodTx;

    final prevRange = range.canShift ? range.shift(-1) : null;

    for (final tx in activeTransactions) {
      if (tx.type != TransactionTypes.withdrawal && tx.type != TransactionTypes.deposit) continue;

      final amount = primaryAmountMinor(tx, primary.code);
      if (amount == null) continue;

      if (isInAnalysisRange(tx.date, range)) {
        final day = analysisDateOnly(tx.date);
        if (earliestPeriodTx == null || day.isBefore(earliestPeriodTx)) earliestPeriodTx = day;
        if (latestPeriodTx == null || day.isAfter(latestPeriodTx)) latestPeriodTx = day;

        final resolved = AnalysisResolvedTx(tx: tx, amountMinor: amount);
        if (tx.type == TransactionTypes.withdrawal) {
          periodExpenseMinor += amount;
          periodExpenses.add(resolved);
          if (biggestExpense == null || amount > biggestExpense.amountMinor) {
            biggestExpense = resolved;
          }
        } else {
          periodIncomeMinor += amount;
          periodIncomes.add(resolved);
        }
      } else if (prevRange != null && isInAnalysisRange(tx.date, prevRange)) {
        final catId = analysisCategoryKey(tx).id;
        if (tx.type == TransactionTypes.withdrawal) {
          prevExpenseMinor += amount;
          prevExpenseByCategory[catId] = (prevExpenseByCategory[catId] ?? 0) + amount;
        } else {
          prevIncomeMinor += amount;
          prevIncomeByCategory[catId] = (prevIncomeByCategory[catId] ?? 0) + amount;
        }
      }
    }

    final expenseCategories = buildAnalysisCategoryBreakdown(
      periodExpenses,
      periodExpenseMinor,
      prevExpenseByCategory,
    );
    final incomeCategories = buildAnalysisCategoryBreakdown(
      periodIncomes,
      periodIncomeMinor,
      prevIncomeByCategory,
    );

    final isActiveCurrentMonth = range.mode == PeriodMode.monthly &&
        range.start != null &&
        range.endExclusive != null &&
        now.year == range.start!.year &&
        now.month == range.start!.month;
    final projection = (isActiveCurrentMonth && now.day >= 2 && periodExpenseMinor > 0)
        ? computeDecomposedProjection(
            range: range,
            transactions: activeTransactions,
            primaryCode: primary.code,
            now: now,
          )
        : null;

    final biggestExpenseDescription = biggestExpense == null
        ? null
        : (biggestExpense.tx.description.trim().isNotEmpty
            ? biggestExpense.tx.description.trim()
            : ((biggestExpense.tx.categoryName ?? '').trim().isNotEmpty
                ? biggestExpense.tx.categoryName!.trim()
                : null));

    final flowSeries = buildAnalysisFlowSeries(
      range: range,
      transactions: activeTransactions,
      primaryCode: primary.code,
    );
    final accountFlows = buildAnalysisAccountFlows(
      expenses: periodExpenses,
      incomes: periodIncomes,
      accountById: <String, Account>{for (final account in accounts) account.id: account},
    );
    final sparkline = buildAnalysisNetWorthSparkline(
      range: range,
      transactions: activeTransactions,
      accounts: accounts,
      primaryCode: primary.code,
      now: now,
    );
    final dayCount = analysisPeriodDayCount(
      range: range,
      earliestTx: earliestPeriodTx,
      latestTx: latestPeriodTx,
      now: now,
    );
    final budgetAnalysis = buildAnalysisBudgetProgress(
      range: range,
      expenses: periodExpenses,
      budgets: budgets,
      budgetLimits: budgetLimits,
      primaryCode: primary.code,
      now: now,
    );
    final tagBreakdown = buildAnalysisTagBreakdown(
      expenses: periodExpenses,
      totalExpenseMinor: periodExpenseMinor,
    );
    final billStatuses = buildAnalysisBills(
      range: range,
      bills: bills,
      now: now,
    );

    return AnalysisSnapshot(
      range: range,
      periodExpenseMinor: periodExpenseMinor,
      periodIncomeMinor: periodIncomeMinor,
      periodNetMinor: periodIncomeMinor - periodExpenseMinor,
      prevExpenseMinor: prevExpenseMinor,
      prevIncomeMinor: prevIncomeMinor,
      prevNetMinor: prevIncomeMinor - prevExpenseMinor,
      projectedMonthEndExpenseMinor: projection?.totalProjectedMinor,
      projection: projection,
      coreDailySpendMinor: projection?.coreDailyPaceMinor,
      biggestExpenseDescription: biggestExpenseDescription,
      biggestExpenseMinor: biggestExpense?.amountMinor,
      currencyCode: primary.code,
      currencySymbol: primary.symbol,
      decimalPlaces: primary.decimalPlaces,
      expenseCategories: expenseCategories,
      incomeCategories: incomeCategories,
      expenseFlow: flowSeries.expense,
      incomeFlow: flowSeries.income,
      accountFlows: accountFlows,
      netWorthSparklineMinor: sparkline,
      budgetProgress: budgetAnalysis.items,
      tagBreakdown: tagBreakdown,
      bills: billStatuses,
      unbudgetedExpenseMinor: budgetAnalysis.unbudgetedMinor,
      unbudgetedExpenseCount: budgetAnalysis.unbudgetedCount,
      hasAnyBudgets: budgetAnalysis.hasAnyBudgets,
      savingsRatePercent: periodIncomeMinor > 0
          ? ((periodIncomeMinor - periodExpenseMinor) * 100.0) / periodIncomeMinor
          : null,
      avgDailySpendMinor: periodExpenseMinor ~/ dayCount,
    );
  }

  /// Returns absolute amount in [primaryCode] minor units, or `null` if the
  /// transaction is in a foreign currency without a converted `pcAmountMinor`.
  static int? primaryAmountMinor(Transaction tx, String primaryCode) =>
      analysisPrimaryAmountMinor(tx, primaryCode);
}

class _CachedDbRows {
  const _CachedDbRows({
    required this.currencies,
    required this.accounts,
    required this.transactions,
    required this.budgets,
    required this.budgetLimits,
    required this.bills,
  });

  final List<Currency> currencies;
  final List<Account> accounts;
  final List<Transaction> transactions;
  final List<Budget> budgets;
  final List<BudgetLimit> budgetLimits;
  final List<Bill> bills;
}
