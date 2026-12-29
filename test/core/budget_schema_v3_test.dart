import 'dart:convert';
import 'dart:io';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transactions_local_data_source.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

void main() {
  test('migrates SQLite schema v2 to v3 preserving existing transactions and adds budget tables', () async {
    final tempDir = await Directory.systemTemp.createTemp('amberfly_v2_v3_');
    final dbFile = File(p.join(tempDir.path, 'legacy_v2.sqlite'));
    addTearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    final db = AppDatabase.forTesting(
      NativeDatabase(
        dbFile,
        setup: (raw) {
          raw.execute('''
            CREATE TABLE currencies (
              id TEXT NOT NULL PRIMARY KEY,
              code TEXT NOT NULL UNIQUE,
              name TEXT NOT NULL,
              symbol TEXT NOT NULL,
              decimal_places INTEGER NOT NULL DEFAULT 2,
              enabled INTEGER NOT NULL DEFAULT 1,
              is_primary INTEGER NOT NULL DEFAULT 0,
              updated_at TEXT NULL
            );
            CREATE TABLE accounts (
              id TEXT NOT NULL PRIMARY KEY,
              name TEXT NOT NULL,
              type TEXT NOT NULL,
              account_role TEXT NULL,
              active INTEGER NOT NULL DEFAULT 1,
              include_net_worth INTEGER NOT NULL DEFAULT 1,
              object_has_currency_setting INTEGER NOT NULL DEFAULT 1,
              currency_id TEXT NULL,
              currency_code TEXT NOT NULL,
              currency_name TEXT NOT NULL DEFAULT '',
              currency_symbol TEXT NOT NULL,
              currency_decimal_places INTEGER NOT NULL DEFAULT 2,
              primary_currency_id TEXT NULL,
              primary_currency_code TEXT NULL,
              primary_currency_symbol TEXT NULL,
              primary_currency_decimal_places INTEGER NULL,
              current_balance_minor INTEGER NOT NULL DEFAULT 0,
              pc_current_balance_minor INTEGER NULL,
              opening_balance_minor INTEGER NOT NULL DEFAULT 0,
              virtual_balance_minor INTEGER NOT NULL DEFAULT 0,
              credit_card_type TEXT NULL,
              liability_type TEXT NULL,
              liability_direction TEXT NULL,
              notes TEXT NULL,
              last_activity TEXT NULL,
              updated_at TEXT NULL,
              synced_at INTEGER NULL
            );
            CREATE TABLE account_meta (
              account_id TEXT NOT NULL PRIMARY KEY REFERENCES accounts(id) ON DELETE CASCADE,
              local_role TEXT NOT NULL DEFAULT 'none',
              reserve_minor INTEGER NOT NULL DEFAULT 0,
              display_order INTEGER NOT NULL DEFAULT 0,
              updated_at INTEGER NOT NULL
            );
            CREATE TABLE categories (
              id TEXT NOT NULL PRIMARY KEY,
              name TEXT NOT NULL,
              color TEXT NULL,
              notes TEXT NULL,
              object_has_currency_setting INTEGER NOT NULL DEFAULT 0,
              primary_currency_code TEXT NULL,
              primary_currency_symbol TEXT NULL,
              primary_currency_decimal_places INTEGER NULL,
              updated_at TEXT NULL,
              synced_at INTEGER NULL
            );
            CREATE TABLE transactions (
              local_id TEXT NOT NULL PRIMARY KEY,
              external_id TEXT NULL,
              remote_id TEXT NULL,
              transaction_journal_id TEXT NULL,
              type TEXT NOT NULL,
              date INTEGER NOT NULL,
              amount_minor INTEGER NOT NULL,
              pc_amount_minor INTEGER NULL,
              foreign_amount_minor INTEGER NULL,
              currency_id TEXT NULL,
              currency_code TEXT NOT NULL,
              currency_symbol TEXT NOT NULL,
              currency_decimal_places INTEGER NOT NULL DEFAULT 2,
              foreign_currency_code TEXT NULL,
              foreign_currency_symbol TEXT NULL,
              foreign_currency_decimal_places INTEGER NULL,
              primary_currency_id TEXT NULL,
              primary_currency_code TEXT NULL,
              primary_currency_symbol TEXT NULL,
              primary_currency_decimal_places INTEGER NULL,
              source_id TEXT NULL,
              source_name TEXT NULL,
              source_type TEXT NULL,
              destination_id TEXT NULL,
              destination_name TEXT NULL,
              destination_type TEXT NULL,
              category_id TEXT NULL,
              category_name TEXT NULL,
              description TEXT NOT NULL,
              notes TEXT NULL,
              tags_json TEXT NULL,
              reconciled INTEGER NOT NULL DEFAULT 0,
              is_deleted INTEGER NOT NULL DEFAULT 0,
              split_count INTEGER NOT NULL DEFAULT 1,
              sync_state TEXT NOT NULL DEFAULT 'synced',
              last_error TEXT NULL,
              created_at INTEGER NOT NULL,
              updated_at INTEGER NOT NULL
            );
            CREATE TABLE sync_queue (
              id TEXT NOT NULL PRIMARY KEY,
              entity_type TEXT NOT NULL,
              entity_local_id TEXT NOT NULL,
              operation TEXT NOT NULL,
              payload_json TEXT NOT NULL,
              status TEXT NOT NULL DEFAULT 'pending',
              attempts INTEGER NOT NULL DEFAULT 0,
              last_error TEXT NULL,
              last_status_code INTEGER NULL,
              external_id TEXT NULL,
              remote_id TEXT NULL,
              transaction_journal_id TEXT NULL,
              created_at INTEGER NOT NULL,
              updated_at INTEGER NOT NULL,
              next_retry_at INTEGER NULL
            );
            CREATE TABLE app_settings (
              key TEXT NOT NULL PRIMARY KEY,
              value TEXT NOT NULL,
              updated_at INTEGER NOT NULL
            );
            INSERT INTO transactions (local_id, type, date, amount_minor, currency_code, currency_symbol, description, created_at, updated_at)
            VALUES ('tx-legacy', 'withdrawal', 1733011200, 1500, 'USD', '\$', 'Legacy Coffee', 1733011200, 1733011200);
            PRAGMA user_version = 2;
          ''');
        },
      ),
    );
    addTearDown(db.close);

    final tx = await (db.select(db.transactions)..where((t) => t.localId.equals('tx-legacy'))).getSingle();
    expect(tx.description, 'Legacy Coffee');
    expect(tx.budgetId, isNull);
    expect(tx.budgetName, isNull);

    await db.into(db.budgets).insert(BudgetsCompanion.insert(id: 'b1', name: 'Dining', order: const Value(3)));
    await db.into(db.budgetLimits).insert(
          BudgetLimitsCompanion.insert(
            id: 'bl1',
            budgetId: 'b1',
            start: DateTime.utc(2026, 12, 1),
            end: DateTime.utc(2026, 12, 31),
            currencyCode: 'USD',
            currencySymbol: r'$',
            amountMinor: 50000,
          ),
        );

    expect((await db.select(db.budgets).get()).length, 1);
    expect((await db.select(db.budgetLimits).get()).length, 1);

    await db.clearAllData();
    expect(await db.select(db.budgets).get(), isEmpty);
    expect(await db.select(db.budgetLimits).get(), isEmpty);
    expect(await db.select(db.transactions).get(), isEmpty);
  });

  group('Transactions budget filtering & payloads', () {
    late AppDatabase db;
    late TransactionsLocalDataSourceImpl ds;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      ds = TransactionsLocalDataSourceImpl(db, const Uuid());
    });

    tearDown(() => db.close());

    test('filters by budgetId, unbudgetedOnly, and searches budgetName', () async {
      final date = DateTime.utc(2026, 12, 10);
      final budgeted = await ds.createTransaction(
        TransactionDraft(
          type: TransactionTypes.withdrawal,
          date: date,
          amountMinor: 2000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          description: 'Market run',
          budgetId: 'b-food',
          budgetName: 'Groceries',
        ),
      );
      final unbudgeted = await ds.createTransaction(
        TransactionDraft(
          type: TransactionTypes.withdrawal,
          date: date,
          amountMinor: 500,
          currencyCode: 'USD',
          currencySymbol: r'$',
          description: 'Random snack',
        ),
      );

      expect(const TransactionFilter(budgetId: 'b-food').hasActiveFilters, isTrue);
      expect(const TransactionFilter(unbudgetedOnly: true).hasActiveFilters, isTrue);

      final byBudget = await ds.getTransactions(filter: const TransactionFilter(budgetId: 'b-food'));
      expect(byBudget.map((t) => t.localId).toList(), <String>[budgeted.localId]);

      final onlyUnbudgeted = await ds.getTransactions(filter: const TransactionFilter(unbudgetedOnly: true));
      expect(onlyUnbudgeted.map((t) => t.localId).toList(), <String>[unbudgeted.localId]);

      final bySearch = await ds.getTransactions(filter: const TransactionFilter(query: 'groc'));
      expect(bySearch.map((t) => t.localId).toList(), <String>[budgeted.localId]);
    });

    test('queue payload omits empty budget and clears via budget_id: null on synced update', () async {
      final created = await ds.createTransaction(
        TransactionDraft(
          type: TransactionTypes.withdrawal,
          date: DateTime.utc(2026, 12, 10),
          amountMinor: 1200,
          currencyCode: 'USD',
          currencySymbol: r'$',
          description: 'Lunch',
          budgetId: 'b-food',
          budgetName: 'Groceries',
        ),
      );
      final createQueue = await db.select(db.syncQueue).getSingle();
      final createPayload = jsonDecode(createQueue.payloadJson) as Map<String, dynamic>;
      final createSplit = (createPayload['transactions'] as List).first as Map<String, dynamic>;
      expect(createSplit['budget_id'], 'b-food');
      expect(createSplit.containsKey('budget_name'), isFalse);

      // Simulate synced transaction then clear budget via update.
      await (db.update(db.transactions)..where((t) => t.localId.equals(created.localId))).write(
        const TransactionsCompanion(
          remoteId: Value('900'),
          transactionJournalId: Value('901'),
          syncState: Value(SyncStates.synced),
        ),
      );
      await ds.updateTransaction(
        localId: created.localId,
        draft: TransactionDraft(
          type: TransactionTypes.withdrawal,
          date: DateTime.utc(2026, 12, 10),
          amountMinor: 1200,
          currencyCode: 'USD',
          currencySymbol: r'$',
          description: 'Lunch',
        ),
      );
      final updateQueue = (await (db.select(db.syncQueue)
                ..where((q) => q.operation.equals(SyncStates.pendingUpdate)))
              .getSingle());
      final updatePayload = jsonDecode(updateQueue.payloadJson) as Map<String, dynamic>;
      final updateSplit = (updatePayload['transactions'] as List).first as Map<String, dynamic>;
      expect(updateSplit.containsKey('budget_id'), isTrue);
      expect(updateSplit['budget_id'], isNull);
      expect(updateSplit.containsKey('budget_name'), isFalse);
    });
  });

  test('RouteConstants.searchPath encodes budgetId and unbudgetedOnly', () {
    expect(
      RouteConstants.searchPath(budgetId: 'b-1', unbudgetedOnly: true),
      '/search?budgetId=b-1&unbudgetedOnly=true',
    );
    expect(RouteConstants.searchPath(unbudgetedOnly: false), '/search');
  });
}
