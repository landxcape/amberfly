import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/domain/usecases/get_analysis_snapshot_usecase.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:amberfly/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:amberfly/features/analysis/presentation/widgets/budget_progress_list.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAnalysisSnapshotUseCase extends Mock implements GetAnalysisSnapshotUseCase {}

void main() {
  group('Budget analysis computation', () {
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

    Future<void> seedCurrency() async {
      await db.into(db.currencies).insert(
            CurrenciesCompanion.insert(
              id: 'cur_usd',
              code: 'USD',
              name: 'US Dollar',
              symbol: r'$',
              isPrimary: const Value(true),
            ),
          );
    }

    test('hasAnyBudgets is false when no budgets or limits exist', () async {
      await seedCurrency();
      final range = PeriodRange.forMode(PeriodMode.monthly, now);
      final snapshot = await dataSource.getSnapshot(range: range);

      expect(snapshot.hasAnyBudgets, isFalse);
      expect(snapshot.budgetProgress, isEmpty);
      expect(snapshot.unbudgetedExpenseCount, 0);
      expect(snapshot.unbudgetedExpenseMinor, 0);
    });

    test('aggregates spent, foreign pcAmountMinor, unbudgeted, limits, pace, and sorting', () async {
      await seedCurrency();

      await db.batch((batch) {
        batch.insertAll(db.budgets, [
          BudgetsCompanion.insert(id: 'b_dining', name: 'Dining'),
          BudgetsCompanion.insert(id: 'b_groceries', name: 'Groceries'),
          BudgetsCompanion.insert(id: 'b_transit', name: 'Transit'),
          BudgetsCompanion.insert(id: 'b_misc', name: 'Misc'),
          BudgetsCompanion.insert(id: 'b_nolimit', name: 'Gifts'),
          BudgetsCompanion.insert(
            id: 'b_inactive',
            name: 'Archived',
            active: const Value(false),
          ),
        ]);

        batch.insertAll(db.budgetLimits, [
          // Dining: limit 10000, spent 12000 -> OVER
          BudgetLimitsCompanion.insert(
            id: 'bl_dining',
            budgetId: 'b_dining',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 10000,
          ),
          // Groceries: limit 31000, spent 25000 on day 20/31 -> projected 38750 -> AT RISK
          BudgetLimitsCompanion.insert(
            id: 'bl_groceries',
            budgetId: 'b_groceries',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 31000,
          ),
          // Transit: limit 10000, spent 6000 -> 60% used (on pace)
          BudgetLimitsCompanion.insert(
            id: 'bl_transit',
            budgetId: 'b_transit',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'EUR',
            currencySymbol: '€',
            amountMinor: 9000,
            pcAmountMinor: const Value(10000),
            primaryCurrencyCode: const Value('USD'),
          ),
          // Misc: limit 10000, spent 2000 -> 20% used (on pace)
          BudgetLimitsCompanion.insert(
            id: 'bl_misc',
            budgetId: 'b_misc',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 10000,
          ),
          // Ignored: foreign limit lacking pcAmountMinor
          BudgetLimitsCompanion.insert(
            id: 'bl_misc_eur_unconverted',
            budgetId: 'b_misc',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'EUR',
            currencySymbol: '€',
            amountMinor: 50000,
          ),
          // Ignored: non-overlapping November limit (UTC 23:59:59 must not bleed into Dec in non-UTC offsets)
          BudgetLimitsCompanion.insert(
            id: 'bl_dining_nov',
            budgetId: 'b_dining',
            start: DateTime.utc(2026, 11, 1),
            end: DateTime.utc(2026, 11, 30, 23, 59, 59),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 99999,
          ),
          // Ignored: inactive budget
          BudgetLimitsCompanion.insert(
            id: 'bl_inactive',
            budgetId: 'b_inactive',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 5000,
          ),
        ]);

        batch.insertAll(db.transactions, [
          TransactionsCompanion.insert(
            localId: 't_dining_1',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 5),
            amountMinor: 12000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_dining'),
            budgetName: const Value('Dining'),
            description: 'Steakhouse',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_groc_1',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 10),
            amountMinor: 10000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_groceries'),
            budgetName: const Value('Groceries'),
            description: 'Market 1',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_groc_2',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 12),
            amountMinor: 8000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_groceries'),
            budgetName: const Value('Groceries'),
            description: 'Market 2',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_groc_3',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 14),
            amountMinor: 7000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_groceries'),
            budgetName: const Value('Groceries'),
            description: 'Market 3',
            createdAt: now,
            updatedAt: now,
          ),
          // Foreign currency tx converted via pcAmountMinor
          TransactionsCompanion.insert(
            localId: 't_transit_eur',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 11),
            amountMinor: 5000,
            currencyCode: 'EUR',
            currencySymbol: '€',
            pcAmountMinor: const Value(6000),
            primaryCurrencyCode: const Value('USD'),
            budgetId: const Value('b_transit'),
            budgetName: const Value('Transit'),
            description: 'Metro pass',
            createdAt: now,
            updatedAt: now,
          ),
          // Ignored: unconverted foreign tx
          TransactionsCompanion.insert(
            localId: 't_transit_unconverted',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 12),
            amountMinor: 9999,
            currencyCode: 'JPY',
            currencySymbol: '¥',
            budgetId: const Value('b_transit'),
            description: 'Shinkansen',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_misc_1',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 13),
            amountMinor: 2000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_misc'),
            description: 'Stationery',
            createdAt: now,
            updatedAt: now,
          ),
          // Budget with spend but no limit in period
          TransactionsCompanion.insert(
            localId: 't_gifts',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 14),
            amountMinor: 4000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_nolimit'),
            description: 'Birthday gift',
            createdAt: now,
            updatedAt: now,
          ),
          // Unbudgeted withdrawals
          TransactionsCompanion.insert(
            localId: 't_unb_1',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 15),
            amountMinor: 1500,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Coffee',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_unb_2',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 16),
            amountMinor: 2500,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value(''),
            description: 'Snacks',
            createdAt: now,
            updatedAt: now,
          ),
          // Unsynced local draft without budget (ignored in unbudgeted alerts until synced)
          TransactionsCompanion.insert(
            localId: 't_unb_pending',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 17),
            amountMinor: 3300,
            currencyCode: 'USD',
            currencySymbol: r'$',
            syncState: const Value(SyncStates.pendingCreate),
            description: 'Pending coffee',
            createdAt: now,
            updatedAt: now,
          ),
          // Ignored: deposit, transfer, deleted
          TransactionsCompanion.insert(
            localId: 't_dep',
            type: TransactionTypes.deposit,
            date: DateTime(2026, 12, 1),
            amountMinor: 50000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Salary',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_xfer',
            type: TransactionTypes.transfer,
            date: DateTime(2026, 12, 2),
            amountMinor: 5000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            description: 'Transfer',
            createdAt: now,
            updatedAt: now,
          ),
          TransactionsCompanion.insert(
            localId: 't_del',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 12, 3),
            amountMinor: 9000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_misc'),
            isDeleted: const Value(true),
            description: 'Deleted',
            createdAt: now,
            updatedAt: now,
          ),
        ]);
      });

      final range = PeriodRange.forMode(PeriodMode.monthly, now);
      final snapshot = await dataSource.getSnapshot(range: range);

      expect(snapshot.hasAnyBudgets, isTrue);
      expect(snapshot.unbudgetedExpenseCount, 2);
      expect(snapshot.unbudgetedExpenseMinor, 4000);

      // Sort order: Dining (over) -> Groceries (at risk) -> Transit (60%) -> Misc (20%) -> Gifts (no limit)
      expect(
        snapshot.budgetProgress.map((b) => b.budgetId).toList(),
        ['b_dining', 'b_groceries', 'b_transit', 'b_misc', 'b_nolimit'],
      );

      final dining = snapshot.budgetProgress[0];
      expect(dining.isOver, isTrue);
      expect(dining.isAtRisk, isFalse);
      expect(dining.limitMinor, 10000);
      expect(dining.spentMinor, 12000);
      expect(dining.remainingPerDayMinor, isNull);
      expect(dining.elapsedRatio, closeTo(20 / 31, 0.0001));

      final groceries = snapshot.budgetProgress[1];
      expect(groceries.isOver, isFalse);
      expect(groceries.isAtRisk, isTrue);
      expect(groceries.projectedMinor, (25000 * 31) ~/ 20);
      // Remaining = 6000, daysRemaining = 11 -> 6000 ~/ 11 = 545
      expect(groceries.remainingPerDayMinor, 6000 ~/ 11);

      final transit = snapshot.budgetProgress[2];
      expect(transit.limitMinor, 10000);
      expect(transit.spentMinor, 6000);
      expect(transit.isOver, isFalse);
      // Single-tx budget stays free of linear projection false alarms
      expect(transit.projectedMinor, isNull);
      expect(transit.isAtRisk, isFalse);

      final gifts = snapshot.budgetProgress[4];
      expect(gifts.limitMinor, isNull);
      expect(gifts.spentMinor, 4000);
      expect(gifts.isOver, isFalse);
      expect(gifts.isAtRisk, isFalse);
    });

    test('sums overlapping limits across multi-month ranges and clears pace for past periods', () async {
      await seedCurrency();

      await db.into(db.budgets).insert(
            BudgetsCompanion.insert(id: 'b_food', name: 'Food'),
          );
      await db.batch((batch) {
        batch.insertAll(db.budgetLimits, [
          BudgetLimitsCompanion.insert(
            id: 'bl_oct',
            budgetId: 'b_food',
            start: DateTime.utc(2026, 10, 1),
            end: DateTime.utc(2026, 10, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 10000,
          ),
          BudgetLimitsCompanion.insert(
            id: 'bl_nov',
            budgetId: 'b_food',
            start: DateTime.utc(2026, 11, 1),
            end: DateTime.utc(2026, 11, 30),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 12000,
          ),
          BudgetLimitsCompanion.insert(
            id: 'bl_dec',
            budgetId: 'b_food',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 15000,
          ),
        ]);
        batch.insert(
          db.transactions,
          TransactionsCompanion.insert(
            localId: 't_oct',
            type: TransactionTypes.withdrawal,
            date: DateTime(2026, 10, 15),
            amountMinor: 8000,
            currencyCode: 'USD',
            currencySymbol: r'$',
            budgetId: const Value('b_food'),
            description: 'Oct food',
            createdAt: now,
            updatedAt: now,
          ),
        );
      });

      final q4Range = PeriodRange.forMode(PeriodMode.threeMonths, now);
      final q4Snapshot = await dataSource.getSnapshot(range: q4Range);
      expect(q4Snapshot.budgetProgress.single.limitMinor, 37000);
      expect(q4Snapshot.budgetProgress.single.spentMinor, 8000);
      expect(q4Snapshot.budgetProgress.single.elapsedRatio, isNotNull);

      final novRange = PeriodRange.forMode(PeriodMode.monthly, DateTime(2026, 11, 15));
      final novSnapshot = await dataSource.getSnapshot(range: novRange);
      final novFood = novSnapshot.budgetProgress.single;
      expect(novFood.limitMinor, 12000);
      expect(novFood.elapsedRatio, isNull);
      expect(novFood.remainingPerDayMinor, isNull);
      expect(novFood.projectedMinor, isNull);
    });

    test('does not project on day 1 of an active period', () async {
      final dayOne = DateTime(2026, 12, 1);
      final dsDayOne = AnalysisLocalDataSourceImpl(db, nowProvider: () => dayOne);
      await seedCurrency();

      await db.into(db.budgets).insert(BudgetsCompanion.insert(id: 'b_food', name: 'Food'));
      await db.into(db.budgetLimits).insert(
            BudgetLimitsCompanion.insert(
              id: 'bl_dec',
              budgetId: 'b_food',
              start: DateTime.utc(2026, 12, 1),
              end: DateTime.utc(2026, 12, 31),
              currencyCode: 'USD',
              currencySymbol: r'$',
              amountMinor: 10000,
            ),
          );
      await db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              localId: 't_d1',
              type: TransactionTypes.withdrawal,
              date: DateTime(2026, 12, 1),
              amountMinor: 5000,
              currencyCode: 'USD',
              currencySymbol: r'$',
              budgetId: const Value('b_food'),
              description: 'Day 1 big shop',
              createdAt: dayOne,
              updatedAt: dayOne,
            ),
          );

      final snapshot = await dsDayOne.getSnapshot(
        range: PeriodRange.forMode(PeriodMode.monthly, dayOne),
      );
      final food = snapshot.budgetProgress.single;
      expect(food.projectedMinor, isNull);
      expect(food.isAtRisk, isFalse);
      expect(food.elapsedRatio, closeTo(1 / 31, 0.0001));
      expect(food.remainingPerDayMinor, 5000 ~/ 30);
    });

    test('UTC month-end limit does not overlap next month in positive UTC offsets', () async {
      await seedCurrency();
      await db.into(db.budgets).insert(BudgetsCompanion.insert(id: 'b_tz', name: 'Rent'));
      await db.batch((batch) {
        batch.insertAll(db.budgetLimits, [
          BudgetLimitsCompanion.insert(
            id: 'bl_nov_tz',
            budgetId: 'b_tz',
            start: DateTime.utc(2026, 11, 1),
            end: DateTime.utc(2026, 11, 30, 23, 59, 59),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 50000,
          ),
          BudgetLimitsCompanion.insert(
            id: 'bl_dec_tz',
            budgetId: 'b_tz',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31, 23, 59, 59),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 60000,
          ),
        ]);
      });

      final decSnapshot = await dataSource.getSnapshot(
        range: PeriodRange.forMode(PeriodMode.monthly, DateTime(2026, 12, 20)),
      );
      expect(decSnapshot.budgetProgress.single.limitMinor, 60000);

      final novSnapshot = await dataSource.getSnapshot(
        range: PeriodRange.forMode(PeriodMode.monthly, DateTime(2026, 11, 15)),
      );
      expect(novSnapshot.budgetProgress.single.limitMinor, 50000);
    });
  });

  group('BudgetProgressList widget', () {
    const items = <BudgetProgressItem>[
      BudgetProgressItem(
        budgetId: 'b_over',
        name: 'Dining Out',
        limitMinor: 10000,
        spentMinor: 12500,
        transactionCount: 5,
        elapsedRatio: 0.65,
        isOver: true,
        isAtRisk: false,
      ),
      BudgetProgressItem(
        budgetId: 'b_risk',
        name: 'Groceries',
        limitMinor: 30000,
        spentMinor: 25000,
        transactionCount: 8,
        elapsedRatio: 0.65,
        remainingPerDayMinor: 500,
        projectedMinor: 38000,
        isOver: false,
        isAtRisk: true,
      ),
      BudgetProgressItem(
        budgetId: 'b_ok',
        name: 'Utilities',
        limitMinor: 20000,
        spentMinor: 8000,
        transactionCount: 2,
        elapsedRatio: 0.65,
        remainingPerDayMinor: 1200,
        isOver: false,
        isAtRisk: false,
      ),
    ];

    testWidgets('renders pace markers, badges, tap callbacks, and unbudgeted row at 360px',
        (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      String? tappedBudgetId;
      var tappedUnbudgeted = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: BudgetProgressList(
                items: items,
                unbudgetedExpenseMinor: 4200,
                unbudgetedExpenseCount: 3,
                currencyCode: 'USD',
                currencySymbol: r'$',
                decimalPlaces: 2,
                onBudgetTap: (id) => tappedBudgetId = id,
                onUnbudgetedTap: () => tappedUnbudgeted = true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Dining Out'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Utilities'), findsOneWidget);
      expect(find.byKey(const Key('budget_pace_marker')), findsNWidgets(3));
      expect(find.text('analysis.budget_at_risk'), findsOneWidget);
      expect(find.text('analysis.budget_on_pace'), findsOneWidget);
      expect(find.text('analysis.budget_unbudgeted'), findsOneWidget);

      await tester.tap(find.text('Dining Out'));
      await tester.pumpAndSettle();
      expect(tappedBudgetId, 'b_over');

      await tester.tap(find.text('analysis.budget_unbudgeted'));
      await tester.pumpAndSettle();
      expect(tappedUnbudgeted, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('masks every monetary amount when obscured is true', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: BudgetProgressList(
                items: items,
                unbudgetedExpenseMinor: 4200,
                unbudgetedExpenseCount: 3,
                currencyCode: 'USD',
                currencySymbol: r'$',
                decimalPlaces: 2,
                obscured: true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining(r'$'), findsNothing);
      expect(find.textContaining('125.00'), findsNothing);
      expect(find.textContaining('42.00'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('AnalysisScreen budget dimension integration', () {
    late _MockGetAnalysisSnapshotUseCase getSnapshot;
    final range = PeriodRange.forMode(PeriodMode.monthly, DateTime(2026, 12, 20));

    setUpAll(() {
      registerFallbackValue(range);
    });

    setUp(() async {
      await sl.reset();
      getSnapshot = _MockGetAnalysisSnapshotUseCase();
      sl.registerFactory<AnalysisBloc>(
        () => AnalysisBloc(getSnapshot, nowProvider: () => DateTime(2026, 12, 20)),
      );
    });

    tearDown(() async {
      await sl.reset();
    });

    testWidgets('shows Budget/Category pill and hides Expense/Income when Budget active',
        (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final snapshot = AnalysisSnapshot(
        range: range,
        periodExpenseMinor: 20000,
        periodIncomeMinor: 50000,
        periodNetMinor: 30000,
        currencyCode: 'USD',
        currencySymbol: r'$',
        avgDailySpendMinor: 645,
        hasAnyBudgets: true,
        unbudgetedExpenseCount: 2,
        unbudgetedExpenseMinor: 3000,
        budgetProgress: const <BudgetProgressItem>[
          BudgetProgressItem(
            budgetId: 'b_dining',
            name: 'Dining',
            limitMinor: 10000,
            spentMinor: 12000,
            transactionCount: 4,
            elapsedRatio: 0.65,
            isOver: true,
            isAtRisk: false,
          ),
        ],
      );

      when(() => getSnapshot(range: any(named: 'range')))
          .thenAnswer((_) async => Right(snapshot));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const AnalysisScreen(),
        ),
      );
      await tester.pumpAndSettle();

      // Quick insights surfaces alert budget + unbudgeted first.
      expect(find.text('Dining'), findsOneWidget);
      expect(find.text('analysis.budget_unbudgeted'), findsOneWidget);

      // Breakdown shows Budget | Category toggle plus Expense | Income toggle while on Category.
      expect(find.text('analysis.dimension_budget'), findsNWidgets(2)); // insight label + pill
      expect(find.text('analysis.dimension_category'), findsOneWidget);
      expect(find.text('analysis.expense_short'), findsOneWidget);
      expect(find.text('analysis.income_short'), findsOneWidget);

      // Switch to Budget dimension: Expense | Income toggle hides and BudgetProgressList appears.
      await tester.tap(find.text('analysis.dimension_budget').first);
      await tester.pumpAndSettle();

      expect(find.byType(BudgetProgressList), findsOneWidget);
      expect(find.text('analysis.expense_short'), findsNothing);
      expect(find.text('analysis.income_short'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('falls back cleanly to category breakdown when hasAnyBudgets is false',
        (tester) async {
      final snapshot = AnalysisSnapshot(
        range: range,
        periodExpenseMinor: 20000,
        periodIncomeMinor: 50000,
        periodNetMinor: 30000,
        currencyCode: 'USD',
        currencySymbol: r'$',
        avgDailySpendMinor: 645,
        hasAnyBudgets: false,
      );

      when(() => getSnapshot(range: any(named: 'range')))
          .thenAnswer((_) async => Right(snapshot));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const AnalysisScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('analysis.dimension_budget'), findsNothing);
      expect(find.text('analysis.dimension_category'), findsOneWidget);
      expect(find.text('analysis.dimension_tags'), findsOneWidget);
      expect(find.text('analysis.expense_short'), findsOneWidget);
      expect(find.text('analysis.income_short'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
