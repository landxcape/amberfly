import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transactions_local_data_source.dart';
import 'package:amberfly/features/transactions/presentation/widgets/period_header_bar.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('TransactionsLocalDataSourceImpl.getPriorNetMinor', () {
    late AppDatabase db;
    late TransactionsLocalDataSourceImpl local;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      local = TransactionsLocalDataSourceImpl(db, const Uuid());
      await db.into(db.appSettings).insert(
            AppSettingsCompanion.insert(
              key: StorageKeys.primaryCurrencyCode,
              value: 'NPR',
              updatedAt: DateTime.utc(2026, 12, 1),
            ),
          );
    });

    tearDown(() async {
      await db.close();
    });

    Future<void> seedTx({
      required String id,
      required String type,
      required DateTime date,
      required int amountMinor,
      int? pcAmountMinor,
      String currencyCode = 'NPR',
      bool isDeleted = false,
    }) {
      return db.into(db.transactions).insert(
            TransactionsCompanion.insert(
              localId: id,
              type: type,
              date: date,
              amountMinor: amountMinor,
              pcAmountMinor: Value(pcAmountMinor),
              currencyCode: currencyCode,
              currencySymbol: 'Rs.',
              description: id,
              isDeleted: Value(isDeleted),
              createdAt: date,
              updatedAt: date,
            ),
          );
    }

    test('sums cumulative deposit minus withdrawal before cutoff, ignoring opening balance, transfers, deleted, and cutoff+', () async {
      final cutoff = DateTime(2026, 12, 1);

      // Two months earlier (proves cumulative, not just previous month)
      await seedTx(
        id: 'oct-inc',
        type: TransactionTypes.deposit,
        date: DateTime(2026, 10, 10),
        amountMinor: 100000,
      );
      // Previous month expense
      await seedTx(
        id: 'nov-exp',
        type: TransactionTypes.withdrawal,
        date: DateTime(2026, 11, 20),
        amountMinor: 35000,
      );
      // Foreign currency with primary currency amount
      await seedTx(
        id: 'nov-fx-exp',
        type: TransactionTypes.withdrawal,
        date: DateTime(2026, 11, 25),
        amountMinor: 1000,
        pcAmountMinor: 5000,
        currencyCode: 'USD',
      );
      // Must be ignored: opening balance, transfer, deleted, on/after cutoff
      await seedTx(
        id: 'ob',
        type: TransactionTypes.openingBalance,
        date: DateTime(2025, 7, 23),
        amountMinor: 999999,
      );
      await seedTx(
        id: 'xfer',
        type: TransactionTypes.transfer,
        date: DateTime(2026, 11, 15),
        amountMinor: 50000,
      );
      await seedTx(
        id: 'del',
        type: TransactionTypes.deposit,
        date: DateTime(2026, 11, 12),
        amountMinor: 80000,
        isDeleted: true,
      );
      await seedTx(
        id: 'dec-inc',
        type: TransactionTypes.deposit,
        date: DateTime(2026, 12, 1),
        amountMinor: 40000,
      );

      final priorNet = await local.getPriorNetMinor(cutoff);
      expect(priorNet, 100000 - 35000 - 5000);
    });

    test('persists and reads Records display preferences', () async {
      final defaults = await local.getRecordsDisplayPrefs();
      expect(defaults.mode, PeriodMode.monthly);
      expect(defaults.showTotal, isTrue);
      expect(defaults.carryOver, isFalse);

      await local.setRecordsDisplayPrefs(
        mode: PeriodMode.threeMonths,
        showTotal: false,
        carryOver: true,
      );

      final saved = await local.getRecordsDisplayPrefs();
      expect(saved.mode, PeriodMode.threeMonths);
      expect(saved.showTotal, isFalse);
      expect(saved.carryOver, isTrue);
    });
  });

  testWidgets('PeriodHeaderBar shows Carry over row and adds it to TOTAL* for YTD when start != null', (tester) async {
    final ytd = PeriodRange.forMode(PeriodMode.ytd, DateTime(2026, 12, 25));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: PeriodHeaderBar(
            period: ytd,
            expenseMinor: 20000,
            incomeMinor: 50000,
            carryOverMinor: 60000,
            currencyCode: 'NPR',
            currencySymbol: 'Rs.',
            decimalPlaces: 2,
            carryOver: true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('transactions.period_carry_over'), findsOneWidget);
    expect(find.text('transactions.total_upper*'), findsOneWidget);
    expect(find.text('+Rs. 600.00'), findsOneWidget);
    expect(find.text('+Rs. 900.00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
