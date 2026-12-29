import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AnalysisLocalDataSourceImpl dataSource;
  final now = DateTime(2026, 12, 20);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    dataSource = AnalysisLocalDataSourceImpl(db, nowProvider: () => now);
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seedBaseData() async {
    await db.into(db.currencies).insert(
          CurrenciesCompanion.insert(
            id: 'cur_usd',
            code: 'USD',
            name: 'US Dollar',
            symbol: r'$',
            isPrimary: const Value(true),
          ),
        );

    await db.into(db.accounts).insert(
          AccountsCompanion.insert(
            id: 'acc_checking',
            name: 'Checking',
            type: FireflyAccountTypes.asset,
            currencyCode: 'USD',
            currencySymbol: r'$',
            currentBalanceMinor: const Value(100000),
          ),
        );

    // Seed accountMeta to verify analysis ignores localRole/reserveMinor.
    await db.into(db.accountMeta).insert(
          AccountMetaCompanion.insert(
            accountId: 'acc_checking',
            localRole: const Value('spending_hub'),
            reserveMinor: const Value(10000),
            updatedAt: now,
          ),
        );
  }

  test('computes period totals, category shares, flow, accounts, and excludes transfers/deleted/unconverted foreign', () async {
    await seedBaseData();

    await db.batch((batch) {
      batch.insertAll(db.transactions, [
        TransactionsCompanion.insert(
          localId: 't_food',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 12, 10),
          amountMinor: 3000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc_checking'),
          sourceName: const Value('Checking'),
          categoryId: const Value('cat_food'),
          categoryName: const Value('Food'),
          description: 'Groceries',
          createdAt: now,
          updatedAt: now,
        ),
        TransactionsCompanion.insert(
          localId: 't_rent',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 12, 5),
          amountMinor: 7000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc_checking'),
          sourceName: const Value('Checking'),
          categoryId: const Value('cat_rent'),
          categoryName: const Value('Rent'),
          description: 'Apartment',
          createdAt: now,
          updatedAt: now,
        ),
        TransactionsCompanion.insert(
          localId: 't_salary',
          type: TransactionTypes.deposit,
          date: DateTime(2026, 12, 1),
          amountMinor: 40000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          destinationId: const Value('acc_checking'),
          destinationName: const Value('Checking'),
          categoryId: const Value('cat_salary'),
          categoryName: const Value('Salary'),
          description: 'Payroll',
          createdAt: now,
          updatedAt: now,
        ),
        // Excluded: transfer
        TransactionsCompanion.insert(
          localId: 't_transfer',
          type: TransactionTypes.transfer,
          date: DateTime(2026, 12, 12),
          amountMinor: 5000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc_checking'),
          description: 'Transfer',
          createdAt: now,
          updatedAt: now,
        ),
        // Excluded: soft-deleted
        TransactionsCompanion.insert(
          localId: 't_deleted',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 12, 15),
          amountMinor: 9999,
          currencyCode: 'USD',
          currencySymbol: r'$',
          isDeleted: const Value(true),
          description: 'Deleted expense',
          createdAt: now,
          updatedAt: now,
        ),
        // Excluded: foreign currency missing pcAmountMinor
        TransactionsCompanion.insert(
          localId: 't_foreign_unconverted',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 12, 16),
          amountMinor: 8888,
          currencyCode: 'EUR',
          currencySymbol: '€',
          description: 'EUR no conversion',
          createdAt: now,
          updatedAt: now,
        ),
        // Prior month for 6-period flow and MoM comparison
        TransactionsCompanion.insert(
          localId: 't_nov_exp',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 11, 14),
          amountMinor: 4500,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc_checking'),
          categoryId: const Value('cat_food'),
          categoryName: const Value('Food'),
          description: 'Nov expense',
          createdAt: now,
          updatedAt: now,
        ),
        TransactionsCompanion.insert(
          localId: 't_nov_inc',
          type: TransactionTypes.deposit,
          date: DateTime(2026, 11, 1),
          amountMinor: 35000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          destinationId: const Value('acc_checking'),
          description: 'Nov payroll',
          createdAt: now,
          updatedAt: now,
        ),
      ]);
    });

    final range = PeriodRange.forMode(PeriodMode.monthly, now);
    final snapshot = await dataSource.getSnapshot(range: range);

    expect(snapshot.currencyCode, 'USD');
    expect(snapshot.periodExpenseMinor, 10000);
    expect(snapshot.periodIncomeMinor, 40000);
    expect(snapshot.periodNetMinor, 30000);
    expect(snapshot.prevExpenseMinor, 4500);
    expect(snapshot.prevIncomeMinor, 35000);
    expect(snapshot.prevNetMinor, 30500);
    // Fewer than 2 completed prior months -> no fake straight-line projection
    expect(snapshot.projectedMonthEndExpenseMinor, isNull);
    expect(snapshot.projection, isNull);
    expect(snapshot.coreDailySpendMinor, isNull);
    expect(snapshot.biggestExpenseDescription, 'Apartment');
    expect(snapshot.biggestExpenseMinor, 7000);
    expect(snapshot.savingsRatePercent, 75.0);
    expect(snapshot.avgDailySpendMinor, 10000 ~/ 20);

    // Ranked category breakdown with previous-period amounts
    expect(snapshot.expenseCategories.length, 2);
    expect(snapshot.expenseCategories[0].name, 'Rent');
    expect(snapshot.expenseCategories[0].amountMinor, 7000);
    expect(snapshot.expenseCategories[0].prevAmountMinor, 0);
    expect(snapshot.expenseCategories[0].shareBasisPoints, 7000);
    expect(snapshot.expenseCategories[1].name, 'Food');
    expect(snapshot.expenseCategories[1].amountMinor, 3000);
    expect(snapshot.expenseCategories[1].prevAmountMinor, 4500);
    expect(snapshot.expenseCategories[1].shareBasisPoints, 3000);

    // Historical month has no projected month-end
    final novSnapshot = await dataSource.getSnapshot(range: range.shift(-1));
    expect(novSnapshot.projectedMonthEndExpenseMinor, isNull);
    expect(novSnapshot.biggestExpenseDescription, 'Nov expense');
    expect(novSnapshot.biggestExpenseMinor, 4500);

    // 6-period flow series
    expect(snapshot.expenseFlow.length, 6);
    expect(snapshot.expenseFlow[4].amountMinor, 4500);
    expect(snapshot.expenseFlow[5].amountMinor, 10000);
    expect(snapshot.expenseFlow[5].isCurrent, isTrue);

    // Account flow
    expect(snapshot.accountFlows.length, 1);
    expect(snapshot.accountFlows.first.accountId, 'acc_checking');
    expect(snapshot.accountFlows.first.expenseMinor, 10000);
    expect(snapshot.accountFlows.first.incomeMinor, 40000);

    // 30-day Net Worth sparkline ignores localRole/reserveMinor (ends at 100000).
    expect(snapshot.netWorthSparklineMinor.length, 30);
    expect(snapshot.netWorthSparklineMinor.last, 100000);
    // Start of window (Nov 21) = 100000 - (dec net 30000) = 70000.
    expect(snapshot.netWorthSparklineMinor.first, 70000);
  });

  test('net worth sparkline includes liabilities and respects includeNetWorth flag', () async {
    await seedBaseData();

    await db.batch((batch) {
      batch.insertAll(db.accounts, [
        AccountsCompanion.insert(
          id: 'acc_card',
          name: 'Credit Card',
          type: FireflyAccountTypes.liability,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: const Value(-25000),
        ),
        AccountsCompanion.insert(
          id: 'acc_excluded',
          name: 'Excluded Savings',
          type: FireflyAccountTypes.asset,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: const Value(500000),
          includeNetWorth: const Value(false),
        ),
        AccountsCompanion.insert(
          id: 'acc_inactive',
          name: 'Closed Checking',
          type: FireflyAccountTypes.asset,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: const Value(300000),
          active: const Value(false),
        ),
      ]);
      batch.insertAll(db.transactions, [
        TransactionsCompanion.insert(
          localId: 't_dep',
          type: TransactionTypes.deposit,
          date: DateTime(2026, 12, 18),
          amountMinor: 20000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          destinationId: const Value('acc_checking'),
          description: 'Bonus',
          createdAt: now,
          updatedAt: now,
        ),
        TransactionsCompanion.insert(
          localId: 't_wth',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 12, 19),
          amountMinor: 5000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc_checking'),
          description: 'Dinner',
          createdAt: now,
          updatedAt: now,
        ),
      ]);
    });

    final range = PeriodRange.forMode(PeriodMode.monthly, now);
    final snapshot = await dataSource.getSnapshot(range: range);

    // Current net worth = 100000 (checking) - 25000 (liability) = 75000.
    // Excludes reserve (10000), excluded account (500000), inactive account (300000).
    expect(snapshot.netWorthSparklineMinor.length, 30);
    expect(snapshot.netWorthSparklineMinor.last, 75000);
    // Dec 18 (index 27): before Dec 19 withdrawal (-5000) => 75000 - (-5000) = 80000.
    expect(snapshot.netWorthSparklineMinor[27], 80000);
    // Dec 17 (index 26): before Dec 18 deposit (+20000) => 80000 - 20000 = 60000.
    expect(snapshot.netWorthSparklineMinor[26], 60000);
  });

  test('historical month sparkline ends at month end and backs out post-month net cashflow', () async {
    await seedBaseData();

    await db.batch((batch) {
      batch.insertAll(db.transactions, [
        // Inside November window (ends Nov 30, starts Nov 1)
        TransactionsCompanion.insert(
          localId: 't_nov_dep',
          type: TransactionTypes.deposit,
          date: DateTime(2026, 11, 20),
          amountMinor: 15000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          destinationId: const Value('acc_checking'),
          description: 'Nov income',
          createdAt: now,
          updatedAt: now,
        ),
        // After November, up to today (Dec 20): net +25000
        TransactionsCompanion.insert(
          localId: 't_dec_dep',
          type: TransactionTypes.deposit,
          date: DateTime(2026, 12, 5),
          amountMinor: 30000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          destinationId: const Value('acc_checking'),
          description: 'Dec income',
          createdAt: now,
          updatedAt: now,
        ),
        TransactionsCompanion.insert(
          localId: 't_dec_wth',
          type: TransactionTypes.withdrawal,
          date: DateTime(2026, 12, 10),
          amountMinor: 5000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: const Value('acc_checking'),
          description: 'Dec expense',
          createdAt: now,
          updatedAt: now,
        ),
        // Future transaction after today (Dec 20) must NOT be backed out
        TransactionsCompanion.insert(
          localId: 't_future_dep',
          type: TransactionTypes.deposit,
          date: DateTime(2026, 12, 25),
          amountMinor: 99999,
          currencyCode: 'USD',
          currencySymbol: r'$',
          destinationId: const Value('acc_checking'),
          description: 'Future bonus',
          createdAt: now,
          updatedAt: now,
        ),
      ]);
    });

    final novRange = PeriodRange.forMode(PeriodMode.monthly, DateTime(2026, 11, 15));
    final snapshot = await dataSource.getSnapshot(range: novRange);

    // Current net worth (as of Dec 20) = 100000.
    // Net after Nov 30 through Dec 20 = +30000 - 5000 = +25000.
    // So Nov 30 balance = 100000 - 25000 = 75000.
    expect(snapshot.netWorthSparklineMinor.length, 30);
    expect(snapshot.netWorthSparklineMinor.last, 75000);
    // Start of Nov 30-day window (Nov 1) before Nov 20 deposit (+15000) = 60000.
    expect(snapshot.netWorthSparklineMinor.first, 60000);
  });

  test('computes decomposed projection (fixed due + outlier once + shrunk core) and invalidates cache on insert', () async {
    await db.into(db.currencies).insert(
          CurrenciesCompanion.insert(
            id: 'c_npr',
            code: 'NPR',
            name: 'Nepalese Rupee',
            symbol: 'Rs.',
            decimalPlaces: const Value(2),
            isPrimary: const Value(true),
          ),
        );

    final rows = <TransactionsCompanion>[];
    var seq = 0;
    void addW(DateTime d, int minor, String dest, {String catId = 'c_food', String catName = 'Food'}) {
      seq++;
      rows.add(
        TransactionsCompanion.insert(
          localId: 't_$seq',
          type: TransactionTypes.withdrawal,
          date: d,
          amountMinor: minor,
          currencyCode: 'NPR',
          currencySymbol: 'Rs.',
          destinationName: Value(dest),
          categoryId: Value(catId),
          categoryName: Value(catName),
          description: dest,
          createdAt: now,
          updatedAt: DateTime(2026, 12, 20),
        ),
      );
    }

    // Seed 3 completed months (Sep, Oct, Nov 2026):
    // Fixed Rent (16000) + Fixed EMI (7000) + 5 regular food runs (1000 each)
    for (final m in [9, 10, 11]) {
      addW(DateTime(2026, m, 2), 1600000, 'Landlord', catId: 'c_rent', catName: 'Rent');
      addW(DateTime(2026, m, 25), 700000, 'Auto Loan', catId: 'c_emi', catName: 'EMI');
      for (final day in [3, 8, 14, 20, 26]) {
        addW(DateTime(2026, m, day), 100000, 'Cafe $day');
      }
    }

    // Current month (Dec 2026, up to day 20):
    // - Rent ALREADY paid (16000)
    // - Auto Loan NOT paid yet (should be added as fixedDue = 7000)
    // - 3 small food runs (1000 each)
    // - 1 huge outlier bike repair (10000) counted once, not multiplied
    addW(DateTime(2026, 12, 2), 1600000, 'Landlord', catId: 'c_rent', catName: 'Rent');
    for (final day in [4, 10, 16]) {
      addW(DateTime(2026, 12, day), 100000, 'Cafe $day');
    }
    addW(DateTime(2026, 12, 12), 1000000, 'Big Repair', catId: 'c_misc', catName: 'Misc');

    await db.batch((batch) => batch.insertAll(db.transactions, rows));

    final range = PeriodRange.forMode(PeriodMode.monthly, now);
    final first = await dataSource.getSnapshot(range: range);
    final cached = await dataSource.getSnapshot(range: range);
    expect(identical(first, cached), isTrue);

    final proj = first.projection!;
    expect(proj.fixedPaidMinor, 1600000);
    expect(proj.fixedDueMinor, 700000);
    expect(proj.fixedDueNames, ['Auto Loan']);
    expect(proj.outlierExcessMinor, greaterThan(0));
    expect(proj.coreDailyPaceMinor, lessThan(first.avgDailySpendMinor));
    expect(first.coreDailySpendMinor, proj.coreDailyPaceMinor);
    expect(proj.baselineMonthsCount, 3);
    expect(
      proj.totalProjectedMinor,
      proj.spentSoFarMinor + proj.fixedDueMinor + proj.estimatedRemainingVariableMinor,
    );
    expect(first.projectedMonthEndExpenseMinor, proj.totalProjectedMinor);

    // Inserting a new transaction invalidates the fingerprint cache automatically
    await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            localId: 't_new_after_cache',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 19),
            amountMinor: 50000,
            currencyCode: 'NPR',
            currencySymbol: 'Rs.',
            destinationName: const Value('Tea Shop'),
            categoryId: const Value('c_food'),
            categoryName: const Value('Food'),
            description: 'Tea',
            createdAt: now,
            updatedAt: DateTime(2026, 12, 20, 12),
          ),
        );

    final updated = await dataSource.getSnapshot(range: range);
    expect(updated.periodExpenseMinor, first.periodExpenseMinor + 50000);
  });
}
