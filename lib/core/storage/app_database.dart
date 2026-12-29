import 'dart:io';

import 'package:amberfly/core/storage/tables/amberfly_tables.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Currencies,
    Accounts,
    AccountMeta,
    Categories,
    Budgets,
    BudgetLimits,
    Bills,
    PiggyBanks,
    Tags,
    JournalLinks,
    Attachments,
    Transactions,
    SyncQueue,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement('CREATE INDEX IF NOT EXISTS idx_tx_date ON transactions (date DESC)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_tx_external_id ON transactions (external_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_tx_remote_id ON transactions (remote_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_tx_sync_state ON transactions (sync_state)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_tx_budget_id ON transactions (budget_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_bl_budget_id ON budget_limits (budget_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_bl_start_end ON budget_limits (start, end)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_sq_status ON sync_queue (status)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_sq_entity_local ON sync_queue (entity_local_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_jl_inward ON journal_links (inward_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_jl_outward ON journal_links (outward_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_att_attachable ON attachments (attachable_type, attachable_id)');
          await customStatement('CREATE INDEX IF NOT EXISTS idx_att_remote_id ON attachments (remote_id)');
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(transactions, transactions.splitCount);
          }
          if (from < 3) {
            await m.createTable(budgets);
            await m.createTable(budgetLimits);
            await m.addColumn(transactions, transactions.budgetId);
            await m.addColumn(transactions, transactions.budgetName);
            await customStatement('CREATE INDEX IF NOT EXISTS idx_tx_budget_id ON transactions (budget_id)');
            await customStatement('CREATE INDEX IF NOT EXISTS idx_bl_budget_id ON budget_limits (budget_id)');
            await customStatement('CREATE INDEX IF NOT EXISTS idx_bl_start_end ON budget_limits (start, end)');
          }
          if (from < 4) {
            await m.createTable(bills);
          }
          if (from < 5) {
            await m.createTable(piggyBanks);
          }
          if (from < 6) {
            await m.createTable(tags);
          }
          if (from < 7) {
            await m.createTable(journalLinks);
            await m.createTable(attachments);
            await customStatement('CREATE INDEX IF NOT EXISTS idx_jl_inward ON journal_links (inward_id)');
            await customStatement('CREATE INDEX IF NOT EXISTS idx_jl_outward ON journal_links (outward_id)');
            await customStatement('CREATE INDEX IF NOT EXISTS idx_att_attachable ON attachments (attachable_type, attachable_id)');
            await customStatement('CREATE INDEX IF NOT EXISTS idx_att_remote_id ON attachments (remote_id)');
          }
          if (from < 8) {
            await m.addColumn(transactions, transactions.piggyBankId);
            await m.addColumn(transactions, transactions.piggyBankName);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Clears all user data in foreign-key-safe order (used for backup restore or disconnect wipe).
  Future<void> clearAllData() async {
    await transaction(() async {
      await delete(syncQueue).go();
      await delete(transactions).go();
      await delete(budgetLimits).go();
      await delete(budgets).go();
      await delete(bills).go();
      await delete(piggyBanks).go();
      await delete(tags).go();
      await delete(journalLinks).go();
      await delete(attachments).go();
      await delete(accountMeta).go();
      await delete(accounts).go();
      await delete(categories).go();
      await delete(currencies).go();
      await delete(appSettings).go();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'amberfly.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
