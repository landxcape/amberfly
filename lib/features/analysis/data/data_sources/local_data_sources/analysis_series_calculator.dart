import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:easy_localization/easy_localization.dart';

const String analysisUncategorizedId = '__uncategorized__';
const int _sparklineDays = 30;
const int _flowPeriodsCount = 6;
final DateFormat _fmtDay = DateFormat('d');
final DateFormat _fmtMonthDay = DateFormat('MMM d');
final DateFormat _fmtMonthShort = DateFormat('MMM');
final DateFormat _fmtYearShort = DateFormat('yy');

class AnalysisPrimaryCurrency {
  const AnalysisPrimaryCurrency({
    required this.code,
    required this.symbol,
    required this.decimalPlaces,
  });

  final String code;
  final String symbol;
  final int decimalPlaces;
}

class AnalysisResolvedTx {
  const AnalysisResolvedTx({required this.tx, required this.amountMinor});

  final Transaction tx;
  final int amountMinor;
}

class _CategoryAcc {
  _CategoryAcc({required this.id, required this.name});

  final String id;
  final String name;
  int amountMinor = 0;
  int count = 0;
}

class _AccountAcc {
  _AccountAcc({
    required this.accountId,
    required this.accountName,
    required this.accountType,
  });

  final String accountId;
  final String accountName;
  final String accountType;
  int expenseMinor = 0;
  int incomeMinor = 0;
}

/// Returns absolute amount in [primaryCode] minor units, or `null` if the
/// transaction is in a foreign currency without a converted `pcAmountMinor`.
int? analysisPrimaryAmountMinor(Transaction tx, String primaryCode) {
  if (tx.currencyCode == primaryCode) {
    return tx.amountMinor.abs();
  }
  if (tx.primaryCurrencyCode == primaryCode && tx.pcAmountMinor != null) {
    return tx.pcAmountMinor!.abs();
  }
  return null;
}

AnalysisPrimaryCurrency resolveAnalysisPrimaryCurrency(
  List<Currency> currencies,
  List<Transaction> transactions,
) {
  final primaryRow = currencies.where((c) => c.isPrimary).firstOrNull ?? currencies.firstOrNull;
  if (primaryRow != null) {
    return AnalysisPrimaryCurrency(
      code: primaryRow.code,
      symbol: primaryRow.symbol,
      decimalPlaces: primaryRow.decimalPlaces,
    );
  }

  for (final tx in transactions) {
    if (tx.isDeleted) continue;
    if (tx.primaryCurrencyCode != null && tx.primaryCurrencyCode!.isNotEmpty) {
      return AnalysisPrimaryCurrency(
        code: tx.primaryCurrencyCode!,
        symbol: tx.primaryCurrencySymbol ?? tx.primaryCurrencyCode!,
        decimalPlaces: tx.primaryCurrencyDecimalPlaces ?? tx.currencyDecimalPlaces,
      );
    }
    if (tx.currencyCode.isNotEmpty) {
      return AnalysisPrimaryCurrency(
        code: tx.currencyCode,
        symbol: tx.currencySymbol,
        decimalPlaces: tx.currencyDecimalPlaces,
      );
    }
  }

  return const AnalysisPrimaryCurrency(code: 'USD', symbol: r'$', decimalPlaces: 2);
}

bool isInAnalysisRange(DateTime date, PeriodRange range) {
  final start = range.start;
  final endExclusive = range.endExclusive;
  if (start != null && date.isBefore(start)) return false;
  if (endExclusive != null && !date.isBefore(endExclusive)) return false;
  return true;
}

DateTime analysisDateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

int analysisPeriodDayCount({
  required PeriodRange range,
  required DateTime? earliestTx,
  required DateTime? latestTx,
  required DateTime now,
}) {
  if (range.start != null && range.endExclusive != null) {
    final startDay = analysisDateOnly(range.start!);
    final endDay = analysisDateOnly(range.endExclusive!);
    final totalDays = endDay.difference(startDay).inDays;
    if (totalDays < 1) return 1;
    final today = analysisDateOnly(now);
    if (!today.isBefore(startDay) && today.isBefore(endDay)) {
      return (today.difference(startDay).inDays + 1).clamp(1, totalDays);
    }
    return totalDays;
  }
  if (earliestTx != null) {
    final end = latestTx ?? analysisDateOnly(now);
    final diff = end.difference(earliestTx).inDays + 1;
    return diff < 1 ? 1 : diff;
  }
  return 1;
}

({String id, String name}) analysisCategoryKey(Transaction tx) {
  final rawId = (tx.categoryId ?? '').trim();
  final rawName = (tx.categoryName ?? '').trim();
  final isUncategorized = rawId.isEmpty && rawName.isEmpty;
  final id = isUncategorized ? analysisUncategorizedId : (rawId.isNotEmpty ? rawId : rawName);
  final name = isUncategorized ? 'Uncategorized' : (rawName.isNotEmpty ? rawName : rawId);
  return (id: id, name: name);
}

List<CategoryBreakdownItem> buildAnalysisCategoryBreakdown(
  List<AnalysisResolvedTx> items,
  int totalMinor,
  Map<String, int> prevByCategory,
) {
  final grouped = <String, _CategoryAcc>{};
  for (final item in items) {
    final key = analysisCategoryKey(item.tx);
    final acc = grouped.putIfAbsent(key.id, () => _CategoryAcc(id: key.id, name: key.name));
    acc.amountMinor += item.amountMinor;
    acc.count += 1;
  }

  final result = grouped.values
      .map(
        (acc) => CategoryBreakdownItem(
          id: acc.id,
          name: acc.name,
          amountMinor: acc.amountMinor,
          prevAmountMinor: prevByCategory[acc.id] ?? 0,
          share: totalMinor > 0 ? acc.amountMinor / totalMinor : 0.0,
          shareBasisPoints: totalMinor > 0 ? (acc.amountMinor * 10000) ~/ totalMinor : 0,
          transactionCount: acc.count,
        ),
      )
      .toList();

  result.sort((a, b) {
    final cmp = b.amountMinor.compareTo(a.amountMinor);
    if (cmp != 0) return cmp;
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  });
  return result;
}

({List<FlowBarItem> expense, List<FlowBarItem> income}) buildAnalysisFlowSeries({
  required PeriodRange range,
  required List<Transaction> transactions,
  required String primaryCode,
}) {
  final baseRange = range.canShift ? range : PeriodRange.forMode(PeriodMode.monthly, range.anchor);
  final buckets = List<PeriodRange>.generate(
    _flowPeriodsCount,
    (i) => baseRange.shift(i - (_flowPeriodsCount - 1)),
    growable: false,
  );
  final expTotals = List<int>.filled(_flowPeriodsCount, 0);
  final incTotals = List<int>.filled(_flowPeriodsCount, 0);

  for (final tx in transactions) {
    if (tx.type != TransactionTypes.withdrawal && tx.type != TransactionTypes.deposit) continue;
    final amount = analysisPrimaryAmountMinor(tx, primaryCode);
    if (amount == null) continue;
    for (var i = 0; i < _flowPeriodsCount; i++) {
      if (!isInAnalysisRange(tx.date, buckets[i])) continue;
      if (tx.type == TransactionTypes.withdrawal) {
        expTotals[i] += amount;
      } else {
        incTotals[i] += amount;
      }
      break;
    }
  }

  final expenseBars = <FlowBarItem>[];
  final incomeBars = <FlowBarItem>[];
  for (var i = 0; i < _flowPeriodsCount; i++) {
    final bucket = buckets[i];
    final label = _shortFlowLabel(bucket);
    final start = bucket.start ?? bucket.anchor;
    final isCurrent = i == _flowPeriodsCount - 1;
    expenseBars.add(FlowBarItem(label: label, start: start, amountMinor: expTotals[i], isCurrent: isCurrent));
    incomeBars.add(FlowBarItem(label: label, start: start, amountMinor: incTotals[i], isCurrent: isCurrent));
  }

  return (expense: expenseBars, income: incomeBars);
}

String _shortFlowLabel(PeriodRange bucket) {
  final d = bucket.start ?? bucket.anchor;
  return switch (bucket.mode) {
    PeriodMode.daily => _fmtDay.format(d),
    PeriodMode.weekly => _fmtMonthDay.format(d),
    PeriodMode.monthly => _fmtMonthShort.format(d),
    PeriodMode.threeMonths => 'Q${((d.month - 1) ~/ 3) + 1}',
    PeriodMode.sixMonths => d.month <= 6 ? 'H1' : 'H2',
    PeriodMode.yearly => _fmtYearShort.format(d),
    PeriodMode.ytd || PeriodMode.allTime => _fmtMonthShort.format(d),
  };
}

List<AccountFlowItem> buildAnalysisAccountFlows({
  required List<AnalysisResolvedTx> expenses,
  required List<AnalysisResolvedTx> incomes,
  required Map<String, Account> accountById,
}) {
  final accMap = <String, _AccountAcc>{};

  for (final item in expenses) {
    final accountId = (item.tx.sourceId ?? '').trim();
    if (accountId.isEmpty) continue;
    final account = accountById[accountId];
    final acc = accMap.putIfAbsent(
      accountId,
      () => _AccountAcc(
        accountId: accountId,
        accountName: account?.name ??
            (item.tx.sourceName?.trim().isNotEmpty == true ? item.tx.sourceName!.trim() : accountId),
        accountType: account?.type ?? (item.tx.sourceType ?? FireflyAccountTypes.asset),
      ),
    );
    acc.expenseMinor += item.amountMinor;
  }

  for (final item in incomes) {
    final accountId = (item.tx.destinationId ?? '').trim();
    if (accountId.isEmpty) continue;
    final account = accountById[accountId];
    final acc = accMap.putIfAbsent(
      accountId,
      () => _AccountAcc(
        accountId: accountId,
        accountName: account?.name ??
            (item.tx.destinationName?.trim().isNotEmpty == true
                ? item.tx.destinationName!.trim()
                : accountId),
        accountType: account?.type ?? (item.tx.destinationType ?? FireflyAccountTypes.asset),
      ),
    );
    acc.incomeMinor += item.amountMinor;
  }

  final result = accMap.values
      .map(
        (a) => AccountFlowItem(
          accountId: a.accountId,
          accountName: a.accountName,
          accountType: a.accountType,
          expenseMinor: a.expenseMinor,
          incomeMinor: a.incomeMinor,
        ),
      )
      .toList();

  result.sort((a, b) {
    final totalA = a.expenseMinor + a.incomeMinor;
    final totalB = b.expenseMinor + b.incomeMinor;
    final cmp = totalB.compareTo(totalA);
    if (cmp != 0) return cmp;
    return a.accountName.toLowerCase().compareTo(b.accountName.toLowerCase());
  });
  return result;
}

List<int> buildAnalysisNetWorthSparkline({
  required PeriodRange range,
  required List<Transaction> transactions,
  required List<Account> accounts,
  required String primaryCode,
  required DateTime now,
}) {
  final today = analysisDateOnly(now);
  final rangeLastDay = range.endExclusive != null
      ? analysisDateOnly(range.endExclusive!.subtract(const Duration(days: 1)))
      : today;
  final endDay = rangeLastDay.isBefore(today) ? rangeLastDay : today;
  final startDay = endDay.subtract(const Duration(days: _sparklineDays - 1));
  final dailyNet = List<int>.filled(_sparklineDays, 0);
  var netAfterEndDay = 0;

  for (final tx in transactions) {
    if (tx.type != TransactionTypes.withdrawal && tx.type != TransactionTypes.deposit) continue;
    final amount = analysisPrimaryAmountMinor(tx, primaryCode);
    if (amount == null) continue;
    final day = analysisDateOnly(tx.date);
    final signed = tx.type == TransactionTypes.deposit ? amount : -amount;
    if (day.isAfter(endDay) && !day.isAfter(today)) {
      netAfterEndDay += signed;
      continue;
    }
    final idx = day.difference(startDay).inDays;
    if (idx < 0 || idx >= _sparklineDays) continue;
    dailyNet[idx] += signed;
  }

  final netWorthAccounts = accounts
      .where(
        (a) =>
            a.active &&
            a.includeNetWorth &&
            (a.type == FireflyAccountTypes.asset ||
                a.type == FireflyAccountTypes.cash ||
                a.type == FireflyAccountTypes.liability ||
                a.type == FireflyAccountTypes.liabilities),
      )
      .toList(growable: false);

  if (netWorthAccounts.isEmpty) {
    // Fallback: cumulative 30-day net cashflow when no net-worth accounts are cached.
    var running = 0;
    return List<int>.generate(_sparklineDays, (i) {
      running += dailyNet[i];
      return running;
    });
  }

  var currentNetWorth = 0;
  for (final account in netWorthAccounts) {
    final balance = account.currencyCode == primaryCode
        ? account.currentBalanceMinor
        : (account.primaryCurrencyCode == primaryCode ? (account.pcCurrentBalanceMinor ?? 0) : 0);
    currentNetWorth += balance;
  }

  // Walk backwards from today to endDay, then across the 30-day window.
  final points = List<int>.filled(_sparklineDays, 0);
  var cursor = currentNetWorth - netAfterEndDay;
  for (var i = _sparklineDays - 1; i >= 0; i--) {
    points[i] = cursor;
    cursor -= dailyNet[i];
  }
  return points;
}
