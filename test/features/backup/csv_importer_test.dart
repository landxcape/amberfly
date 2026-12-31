import 'dart:convert';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_snapshot_codec.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/csv_importer.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:flutter_test/flutter_test.dart';

Account _account({
  required String id,
  required String name,
  required String type,
}) {
  return Account(
    id: id,
    name: name,
    type: type,
    active: true,
    includeNetWorth: type == FireflyAccountTypes.asset || type == FireflyAccountTypes.cash,
    objectHasCurrencySetting: true,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currencyDecimalPlaces: 2,
    currencyName: 'US Dollar',
    currentBalanceMinor: 0,
    openingBalanceMinor: 0,
    virtualBalanceMinor: 0,
  );
}

Category _category(String id, String name) {
  return Category(
    id: id,
    name: name,
    objectHasCurrencySetting: false,
  );
}

Transaction _tx({
  required String localId,
  String? externalId,
  String? transactionJournalId,
  required String type,
  required DateTime date,
  required int amountMinor,
  String? sourceName,
  String? destinationName,
  String? categoryName,
  required String description,
  String? notes,
  List<String> tags = const <String>[],
}) {
  return Transaction(
    localId: localId,
    externalId: externalId,
    transactionJournalId: transactionJournalId,
    type: type,
    date: date,
    amountMinor: amountMinor,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currencyDecimalPlaces: 2,
    sourceName: sourceName,
    destinationName: destinationName,
    categoryName: categoryName,
    description: description,
    notes: notes,
    tagsJson: tags.isEmpty ? null : jsonEncode(tags),
    reconciled: false,
    isDeleted: false,
    splitCount: 1,
    syncState: SyncStates.synced,
    createdAt: date,
    updatedAt: date,
  );
}

void main() {
  final accounts = <Account>[
    _account(id: 'a1', name: 'Checking', type: FireflyAccountTypes.asset),
    _account(id: 'a2', name: 'Savings', type: FireflyAccountTypes.asset),
    _account(id: 'a3', name: 'Wallet', type: FireflyAccountTypes.cash),
    _account(id: 'e1', name: 'Corner Cafe', type: FireflyAccountTypes.expense),
    _account(id: 'r1', name: 'Employer', type: FireflyAccountTypes.revenue),
  ];
  final categories = <Category>[
    _category('c1', 'Food'),
    _category('c2', 'Salary'),
  ];

  group('CsvImporter.parseDate', () {
    test('parses ISO-8601 with offset, UTC, and local date/time formats', () {
      expect(
        CsvImporter.parseDate('2026-12-24T19:32:00Z'),
        DateTime.utc(2026, 12, 24, 19, 32),
      );
      expect(
        CsvImporter.parseDate('2026-12-24T19:32:00+02:00'),
        DateTime.utc(2026, 12, 24, 17, 32),
      );
      final dateOnly = CsvImporter.parseDate('2026-12-24');
      expect(dateOnly, isNotNull);
      expect(dateOnly!.isUtc, isTrue);
      expect(CsvImporter.parseDate('not-a-date'), isNull);
    });
  });

  group('CsvImporter standard Firefly CSV', () {
    test('round-trips BackupSnapshotCodec.buildTransactionsCsv with zero changes', () {
      final existing = <Transaction>[
        _tx(
          localId: 'l1',
          externalId: 'ext-1',
          type: TransactionTypes.withdrawal,
          date: DateTime.utc(2026, 12, 24, 9, 5),
          amountMinor: 1250,
          sourceName: 'Checking',
          destinationName: 'Corner Cafe',
          categoryName: 'Food',
          description: 'Coffee and bagel',
          notes: 'Line 1\nLine 2',
          tags: const <String>['morning', 'work'],
        ),
        _tx(
          localId: 'l2',
          externalId: 'ext-2',
          type: TransactionTypes.transfer,
          date: DateTime.utc(2026, 12, 24, 10, 0),
          amountMinor: 20000,
          sourceName: 'Checking',
          destinationName: 'Savings',
          description: 'Monthly transfer',
        ),
      ];

      final exportedCsv = BackupSnapshotCodec.buildTransactionsCsv(existing);
      final plan = CsvImporter.parseAndPlan(
        rawCsv: exportedCsv,
        accounts: accounts,
        categories: categories,
        existingTransactions: existing,
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
      );

      expect(plan.totalRows, 2);
      expect(plan.unchangedCount, 2);
      expect(plan.newCount, 0);
      expect(plan.updateCount, 0);
      expect(plan.skippedCount, 0);
    });

    test('matches by external_id before fallback and marks changed rows as update', () {
      final existing = <Transaction>[
        _tx(
          localId: 'l1',
          externalId: 'ext-100',
          type: TransactionTypes.withdrawal,
          date: DateTime.utc(2026, 12, 20, 12, 0),
          amountMinor: 1500,
          sourceName: 'Checking',
          destinationName: 'Corner Cafe',
          categoryName: 'Food',
          description: 'Lunch',
        ),
      ];

      const csv = 'type,date,amount,currency_code,source_name,destination_name,category_name,description,notes,external_id,tags\n'
          'withdrawal,2026-12-20T12:00:00Z,17.50,USD,Checking,Corner Cafe,Food,Lunch updated,tip added,ext-100,"work, meal"\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: existing,
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
      );

      expect(plan.updateCount, 1);
      expect(plan.rows.single.matchedExisting?.localId, 'l1');
      expect(plan.rows.single.tags, <String>['work', 'meal']);
      expect(plan.rows.single.amountMinor, 1750);
    });

    test('omits category_name on reconciliation and strictly rejects invalid transfer endpoints', () {
      const csv = 'type,date,amount,source_name,destination_name,category_name,description\n'
          'reconciliation,2026-12-24T09:00:00Z,5.00,Checking,Checking reconciliation (USD),Food,Balance sync\n'
          'transfer,2026-12-24T09:05:00Z,100.00,Checking,,-,Missing dest\n'
          'transfer,2026-12-24T09:06:00Z,100.00,,Savings,,Missing src\n'
          'opening balance,2026-12-24T09:07:00Z,500.00,Initial,Checking,,Skip opening\n'
          'deposit,2026-12-24T09:08:00Z,1000.00,Employer,Checking,Salary,Paycheck\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
      );

      expect(plan.totalRows, 5);
      expect(plan.newCount, 2);
      expect(plan.skippedCount, 3);

      final recRow = plan.rows.firstWhere((r) => r.type == TransactionTypes.reconciliation);
      expect(recRow.action, CsvImportAction.insert);
      expect(recRow.categoryName, isNull);

      final depRow = plan.rows.firstWhere((r) => r.type == TransactionTypes.deposit);
      expect(depRow.action, CsvImportAction.insert);
      expect(depRow.categoryName, 'Salary');
      expect(depRow.categoryId, 'c2');
    });

    test('throws FormatException when required standard Firefly headers are missing', () {
      expect(
        () => CsvImporter.parseAndPlan(
          rawCsv: 'TIME,TYPE,AMOUNT,CATEGORY,ACCOUNT,NOTES\n',
          accounts: accounts,
          categories: categories,
          existingTransactions: const <Transaction>[],
          currencyCode: 'USD',
          currencySymbol: r'$',
          currencyDecimalPlaces: 2,
        ),
        throwsFormatException,
      );
    });

    test('supports Money Manager preset with aliases, rules, and reconciliation categories', () {
      final config = CsvImportConfig.moneyManager().copyWith(
        reconciliationCategories: const <String>['Balance Adjustment'],
        expenseCategoryAliases: const <String, String>{'Dining': 'Food'},
        expenseAccountAliases: const <String, String>{'Dining': 'Corner Cafe'},
        revenueAccountAliases: const <String, String>{'Bonus': 'Employer'},
        rules: const <CsvImportRule>[
          CsvImportRule(
            when: CsvImportRuleCondition(
              date: '2026-02-02',
              type: TransactionTypes.withdrawal,
              category: 'Balance Adjustment',
              notesEquals: 'coffee beans',
            ),
            then: CsvImportRuleAction(setCategory: 'Food', addTags: <String>['coffee']),
          ),
          CsvImportRule(
            when: CsvImportRuleCondition(
              type: TransactionTypes.withdrawal,
              category: 'Auto',
              amount: '150.00',
              notesContainsAny: <String>['installment'],
            ),
            then: CsvImportRuleAction(
              setType: TransactionTypes.transfer,
              setDestinationName: 'Savings',
              setCategory: '',
              addTags: <String>['auto'],
            ),
          ),
        ],
      );

      final roundTripped = CsvImportConfig.parseJson(config.toPrettyJson());
      const csv = 'TIME,TYPE,AMOUNT,CATEGORY,ACCOUNT,NOTES\n'
          '"Feb 02, 2026 9:30 AM",(-) Expense,25.00,Balance Adjustment,Checking,coffee beans\n'
          '"Feb 02, 2026 10:00 AM",(-) Expense,50.00,Balance Adjustment,Checking,sync\n'
          '"Feb 03, 2026 11:15 AM",(-) Expense,150.00,Auto,Checking,monthly installment\n'
          '"Feb 04, 2026 1:00 PM",(-) Expense,12.00,Dining,Checking,Lunch\n'
          '"Feb 05, 2026 2:00 PM",(+) Income,500.00,Bonus,Checking,Q1 bonus\n'
          '"Feb 06, 2026 3:00 PM",(*) Transfer,75.00,-,Checking -> Savings,Move\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
        config: roundTripped,
      );

      expect(plan.totalRows, 6);
      expect(plan.newCount, 6);
      expect(plan.skippedCount, 0);

      expect(plan.rows[0].type, TransactionTypes.withdrawal);
      expect(plan.rows[0].categoryName, 'Food');
      expect(plan.rows[0].tags, <String>['coffee']);

      expect(plan.rows[1].type, TransactionTypes.reconciliation);
      expect(plan.rows[1].destinationName, 'Checking reconciliation (USD)');
      expect(plan.rows[1].categoryName, isNull);

      expect(plan.rows[2].type, TransactionTypes.transfer);
      expect(plan.rows[2].destinationName, 'Savings');
      expect(plan.rows[2].tags, <String>['auto']);

      expect(plan.rows[3].categoryName, 'Food');
      expect(plan.rows[3].destinationName, 'Corner Cafe');

      expect(plan.rows[4].type, TransactionTypes.deposit);
      expect(plan.rows[4].sourceName, 'Employer');

      expect(plan.rows[5].type, TransactionTypes.transfer);
      expect(plan.rows[5].sourceName, 'Checking');
      expect(plan.rows[5].destinationName, 'Savings');
    });

    test('supports liability accounts and Firefly export category header fallback', () {
      final accountsWithLoan = <Account>[
        ...accounts,
        _account(id: 'l1', name: 'Credit Card', type: FireflyAccountTypes.liability),
        _account(id: 'l2', name: 'Auto Loan', type: FireflyAccountTypes.liability),
      ];
      const csv = 'type,date,amount,source_name,destination_name,category,description\n'
          'transfer,2026-12-25T08:00:00Z,200.00,Credit Card,Auto Loan,Loan Payment,EMI\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accountsWithLoan,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
      );

      expect(plan.newCount, 1);
      expect(plan.skippedCount, 0);
      expect(plan.rows.single.sourceId, 'l1');
      expect(plan.rows.single.destinationId, 'l2');
      expect(plan.rows.single.categoryName, 'Loan Payment');
    });

    test('derives short first-line description when CSV description is empty and notes exceed 1000 chars', () {
      final longBody = List<String>.filled(80, '| 1 | item | 100.00 |').join('\n');
      final longNotes = '9th Servicing\n* **Date:** 2026-12-31\n$longBody';
      final csv = 'type,date,amount,source_name,destination_name,category_name,description,notes\n'
          'withdrawal,2026-12-31T08:00:00Z,5285.00,Checking,Bike Shop,Bike,,"$longNotes"\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'NPR',
        currencySymbol: 'Rs.',
        currencyDecimalPlaces: 2,
      );

      expect(plan.newCount, 1);
      expect(plan.rows.single.description, '9th Servicing');
      expect(plan.rows.single.description.length, lessThanOrEqualTo(120));
      expect(plan.rows.single.notes, longNotes);
    });

    test('uses per-row currency decimals and symbols in plan and preview', () {
      const csv = 'type,date,amount,currency_code,source_name,destination_name,description\n'
          'withdrawal,2026-12-25T08:00:00Z,500,jpy,Checking,Corner Cafe,Ramen\n'
          'withdrawal,2026-12-25T09:00:00Z,1.250,kwd,Checking,Corner Cafe,Coffee\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
        currencyDecimalsByCode: const <String, int>{'USD': 2, 'JPY': 0, 'KWD': 3},
        currencySymbolsByCode: const <String, String>{
          'USD': r'$',
          'JPY': '¥',
          'KWD': 'د.ك',
        },
      );

      expect(plan.newCount, 2);
      expect(plan.skippedCount, 0);

      final jpyRow = plan.rows.firstWhere((r) => r.currencyCode == 'JPY');
      expect(jpyRow.amountMinor, 500);
      expect(jpyRow.currencySymbol, '¥');
      expect(jpyRow.currencyDecimalPlaces, 0);

      final kwdRow = plan.rows.firstWhere((r) => r.currencyCode == 'KWD');
      expect(kwdRow.amountMinor, 1250);
      expect(kwdRow.currencySymbol, 'د.ك');
      expect(kwdRow.currencyDecimalPlaces, 3);

      final preview = plan.toPreviewEntity();
      final jpyPreview =
          preview.sampleRows.firstWhere((r) => r.currencyCode == 'JPY');
      final kwdPreview =
          preview.sampleRows.firstWhere((r) => r.currencyCode == 'KWD');
      expect(jpyPreview.currencySymbol, '¥');
      expect(jpyPreview.currencyDecimalPlaces, 0);
      expect(kwdPreview.currencySymbol, 'د.ك');
      expect(kwdPreview.currencyDecimalPlaces, 3);
    });

    test('skips pre-1970 dates, unknown currencies, zero, and oversized amounts', () {
      const csv = 'type,date,amount,currency_code,source_name,destination_name,description\n'
          'withdrawal,1969-12-31T23:59:59Z,10.00,USD,Checking,Corner Cafe,Too old\n'
          'withdrawal,2026-12-25T08:00:00Z,10.00,XYZ,Checking,Corner Cafe,Unknown ccy\n'
          'withdrawal,2026-12-25T08:01:00Z,0.00,USD,Checking,Corner Cafe,Zero\n'
          'withdrawal,2026-12-25T08:02:00Z,10019092020.00,USD,Checking,Corner Cafe,Too huge\n'
          'withdrawal,2026-12-25T08:03:00Z,10.00,USD,Checking,Corner Cafe,Valid\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
        currencyDecimalsByCode: const <String, int>{'EUR': 2},
      );

      expect(plan.totalRows, 5);
      expect(plan.newCount, 1);
      expect(plan.skippedCount, 4);
      expect(plan.warnings.any((w) => w.contains('1969')), isTrue);
      expect(plan.warnings.any((w) => w.contains('unknown currency "XYZ"')), isTrue);
      expect(plan.warnings.any((w) => w.contains('greater than zero')), isTrue);
      expect(plan.warnings.any((w) => w.contains('maximum allowed limit')), isTrue);
    });

    test('enforces account-type rules and never resolves withdrawal destination to asset', () {
      final typedAccounts = <Account>[
        ...accounts,
        _account(id: 'l1', name: 'Auto Loan', type: FireflyAccountTypes.liability),
      ];
      const csv = 'type,date,amount,source_name,destination_name,description\n'
          'withdrawal,2026-12-25T08:00:00Z,10.00,Checking,Savings,Asset dst\n'
          'withdrawal,2026-12-25T08:01:00Z,10.00,Wallet,Corner Cafe,Cash src\n'
          'transfer,2026-12-25T08:02:00Z,10.00,Checking,Checking,Same acct\n'
          'transfer,2026-12-25T08:03:00Z,10.00,Checking,Auto Loan,Asset to loan\n'
          'reconciliation,2026-12-25T08:04:00Z,5.00,Auto Loan,Auto Loan reconciliation (USD),Loan recon\n'
          'reconciliation,2026-12-25T08:05:00Z,5.00,Wallet,Wallet reconciliation (USD),Cash recon\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: typedAccounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
      );

      expect(plan.totalRows, 6);
      expect(plan.newCount, 1);
      expect(plan.skippedCount, 5);

      final withdrawal =
          plan.rows.firstWhere((r) => r.description == 'Asset dst');
      expect(withdrawal.action, CsvImportAction.insert);
      expect(withdrawal.sourceId, 'a1');
      expect(withdrawal.destinationId, isNull);
      expect(withdrawal.destinationName, 'Savings');
    });

    test('clamps notes, tags, external_id, category, and account names', () {
      final longName = 'n' * 300;
      final longCat = 'c' * 150;
      final longExt = 'e' * 300;
      final longNotes = 'm' * 33000;
      final manyTags = List<String>.generate(260, (i) => 't$i').join(',');
      final csv = 'type,date,amount,source_name,destination_name,category_name,description,notes,external_id,tags\n'
          'withdrawal,2026-12-25T08:00:00Z,10.00,Checking,$longName,$longCat,Clamp test,$longNotes,$longExt,"$manyTags"\n';

      final plan = CsvImporter.parseAndPlan(
        rawCsv: csv,
        accounts: accounts,
        categories: categories,
        existingTransactions: const <Transaction>[],
        currencyCode: 'USD',
        currencySymbol: r'$',
        currencyDecimalPlaces: 2,
      );

      expect(plan.newCount, 1);
      final row = plan.rows.single;
      expect(row.destinationName.length, FireflyTextUtils.maxShortNameLength);
      expect(row.categoryName!.length, FireflyTextUtils.maxCategoryNameLength);
      expect(row.externalId!.length, FireflyTextUtils.maxShortNameLength);
      expect(row.notes!.length, FireflyTextUtils.maxNotesLength);
      expect(row.tags.length, FireflyTextUtils.maxTagCount);
    });
  });
}
