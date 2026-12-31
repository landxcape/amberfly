import 'dart:convert';
import 'dart:io';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_snapshot_codec.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/csv_importer.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transaction_local_mappers.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

export 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_snapshot_codec.dart'
    show ParsedBackupSnapshot;

typedef BackupShareHandler = Future<void> Function(
  String filePath, {
  required String mimeType,
  required String text,
});

typedef TempDirProvider = Future<Directory> Function();

abstract interface class BackupLocalDataSource {
  Future<BackupSummaryEntity> getSummary();
  Future<String> exportTransactionsCsv();
  Future<String> exportJsonSnapshot();
  Future<int> restoreJsonSnapshot(String rawJson);
  Future<CsvImportPreviewEntity> previewCsvImport(String rawCsv);
  Future<CsvImportResultEntity> commitCsvImport(String rawCsv);
  Future<CsvImportConfig> getCsvImportConfig();
  Future<void> saveCsvImportConfig(CsvImportConfig config);
  Future<void> resetCsvImportConfig();
}

class BackupLocalDataSourceImpl implements BackupLocalDataSource {
  BackupLocalDataSourceImpl(
    this._db, {
    BackupShareHandler? shareFile,
    TempDirProvider? tempDirProvider,
    DateTime Function()? clock,
    Uuid? uuid,
  })  : _shareFile = shareFile ?? _defaultShareFile,
        _tempDirProvider = tempDirProvider ?? getTemporaryDirectory,
        _clock = clock ?? DateTime.now,
        _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final BackupShareHandler _shareFile;
  final TempDirProvider _tempDirProvider;
  final DateTime Function() _clock;
  final Uuid _uuid;

  static const List<String> csvHeaders = BackupSnapshotCodec.csvHeaders;
  static const List<String> requiredSnapshotKeys =
      BackupSnapshotCodec.requiredSnapshotKeys;

  static String buildTransactionsCsv(List<Transaction> transactions) =>
      BackupSnapshotCodec.buildTransactionsCsv(transactions);

  static ParsedBackupSnapshot validateAndParseSnapshot(String rawJson) =>
      BackupSnapshotCodec.validateAndParseSnapshot(rawJson);

  static Future<void> _defaultShareFile(
    String filePath, {
    required String mimeType,
    required String text,
  }) async {
    await SharePlus.instance.share(
      ShareParams(
        files: <XFile>[XFile(filePath, mimeType: mimeType)],
        text: text,
      ),
    );
  }

  @override
  Future<BackupSummaryEntity> getSummary() async {
    final txRows = await (_db.select(_db.transactions)
          ..where((t) => t.isDeleted.equals(false)))
        .get();
    final accountRows = await _db.select(_db.accounts).get();
    final categoryRows = await _db.select(_db.categories).get();
    final pendingRows = await (_db.select(_db.syncQueue)
          ..where((sq) => sq.status.isIn(const <String>['pending', 'failed'])))
        .get();

    return BackupSummaryEntity(
      transactionCount: txRows.length,
      accountCount: accountRows.length,
      categoryCount: categoryRows.length,
      pendingSyncCount: pendingRows.length,
    );
  }

  @override
  Future<String> exportTransactionsCsv() async {
    final txRows = await (_db.select(_db.transactions)
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy(<OrderingTerm Function($TransactionsTable)>[
            (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
          ]))
        .get();

    final csvContent = buildTransactionsCsv(txRows);
    final dir = await _tempDirProvider();
    final timestamp = _formatTimestamp(_clock());
    final file = File(p.join(dir.path, 'amberfly_transactions_$timestamp.csv'));
    await file.writeAsString(csvContent, flush: true);

    await _shareFile(
      file.path,
      mimeType: 'text/csv',
      text: 'Amberfly transactions export',
    );
    await _recordLastBackup();
    return file.path;
  }

  Future<void> _recordLastBackup() async {
    final now = _clock().toUtc();
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: StorageKeys.lastBackupAt,
            value: now.toIso8601String(),
            updatedAt: now,
          ),
        );
  }

  @override
  Future<String> exportJsonSnapshot() async {
    final currencies = await _db.select(_db.currencies).get();
    final accounts = await _db.select(_db.accounts).get();
    final accountMeta = await _db.select(_db.accountMeta).get();
    final categories = await _db.select(_db.categories).get();
    final budgets = await _db.select(_db.budgets).get();
    final budgetLimits = await _db.select(_db.budgetLimits).get();
    final bills = await _db.select(_db.bills).get();
    final piggyBanks = await _db.select(_db.piggyBanks).get();
    final tags = await _db.select(_db.tags).get();
    final transactions = await _db.select(_db.transactions).get();
    final syncQueue = await _db.select(_db.syncQueue).get();
    final appSettings = await _db.select(_db.appSettings).get();

    final snapshot = BackupSnapshotCodec.encodeSnapshotPayload(
      exportedAt: _clock(),
      currencies: currencies,
      accounts: accounts,
      accountMeta: accountMeta,
      categories: categories,
      budgets: budgets,
      budgetLimits: budgetLimits,
      bills: bills,
      piggyBanks: piggyBanks,
      tags: tags,
      transactions: transactions,
      syncQueue: syncQueue,
      appSettings: appSettings,
    );

    final jsonContent = const JsonEncoder.withIndent('  ').convert(snapshot);
    final dir = await _tempDirProvider();
    final timestamp = _formatTimestamp(_clock());
    final file = File(p.join(dir.path, 'amberfly_snapshot_$timestamp.json'));
    await file.writeAsString(jsonContent, flush: true);

    await _shareFile(
      file.path,
      mimeType: 'application/json',
      text: 'Amberfly local backup snapshot',
    );
    await _recordLastBackup();
    return file.path;
  }

  @override
  Future<int> restoreJsonSnapshot(String rawJson) async {
    final parsed = validateAndParseSnapshot(rawJson);

    await _db.transaction(() async {
      await _db.clearAllData();

      await _db.batch((batch) {
        if (parsed.currencies.isNotEmpty) {
          batch.insertAll(_db.currencies, parsed.currencies);
        }
        if (parsed.accounts.isNotEmpty) {
          batch.insertAll(_db.accounts, parsed.accounts);
        }
        if (parsed.accountMeta.isNotEmpty) {
          batch.insertAll(_db.accountMeta, parsed.accountMeta);
        }
        if (parsed.categories.isNotEmpty) {
          batch.insertAll(_db.categories, parsed.categories);
        }
        if (parsed.budgets.isNotEmpty) {
          batch.insertAll(_db.budgets, parsed.budgets);
        }
        if (parsed.budgetLimits.isNotEmpty) {
          batch.insertAll(_db.budgetLimits, parsed.budgetLimits);
        }
        if (parsed.bills.isNotEmpty) {
          batch.insertAll(_db.bills, parsed.bills);
        }
        if (parsed.piggyBanks.isNotEmpty) {
          batch.insertAll(_db.piggyBanks, parsed.piggyBanks);
        }
        if (parsed.tags.isNotEmpty) {
          batch.insertAll(_db.tags, parsed.tags);
        }
        if (parsed.transactions.isNotEmpty) {
          batch.insertAll(_db.transactions, parsed.transactions);
        }
        if (parsed.syncQueue.isNotEmpty) {
          batch.insertAll(_db.syncQueue, parsed.syncQueue);
        }
        if (parsed.appSettings.isNotEmpty) {
          batch.insertAll(_db.appSettings, parsed.appSettings);
        }
      });
    });

    return parsed.transactions.length;
  }

  @override
  Future<CsvImportConfig> getCsvImportConfig() async {
    final row = await (_db.select(_db.appSettings)
          ..where((s) => s.key.equals(StorageKeys.csvImportConfigJson)))
        .getSingleOrNull();
    if (row == null || row.value.trim().isEmpty) {
      return CsvImportConfig.standardFirefly();
    }
    try {
      return CsvImportConfig.parseJson(row.value);
    } on FormatException {
      return CsvImportConfig.standardFirefly();
    }
  }

  @override
  Future<void> saveCsvImportConfig(CsvImportConfig config) async {
    final now = _clock().toUtc();
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: StorageKeys.csvImportConfigJson,
            value: jsonEncode(config.toJson()),
            updatedAt: now,
          ),
        );
  }

  @override
  Future<void> resetCsvImportConfig() async {
    await (_db.delete(_db.appSettings)
          ..where((s) => s.key.equals(StorageKeys.csvImportConfigJson)))
        .go();
  }

  @override
  Future<CsvImportPreviewEntity> previewCsvImport(String rawCsv) async {
    final plan = await _buildCsvImportPlan(rawCsv);
    return plan.toPreviewEntity();
  }

  @override
  Future<CsvImportResultEntity> commitCsvImport(String rawCsv) async {
    return _db.transaction(() async {
      // Re-run diff inside the transaction to prevent stale-preview races.
      final plan = await _buildCsvImportPlan(rawCsv);
      final now = _clock().toUtc();

      final txInserts = <TransactionsCompanion>[];
      final queueInserts = <SyncQueueCompanion>[];
      final balanceDeltas = <String, int>{};
      var insertedCount = 0;
      var updatedCount = 0;

      for (final row in plan.rows) {
        if (row.action == CsvImportAction.insert) {
          final localId = _uuid.v4();
          final externalId = row.externalId ?? localId;
          final payloadJson = _buildQueuePayloadJson(
            row: row,
            externalId: externalId,
            currencyCode: row.currencyCode ?? plan.currencyCode,
            decimalPlaces: row.currencyDecimalPlaces,
            applyRules: true,
            tags: row.tags,
          );

          txInserts.add(
            TransactionsCompanion.insert(
              localId: localId,
              externalId: Value(externalId),
              type: row.type,
              date: row.date,
              amountMinor: row.amountMinor,
              currencyCode: row.currencyCode ?? plan.currencyCode,
              currencySymbol: row.currencySymbol,
              currencyDecimalPlaces: Value(row.currencyDecimalPlaces),
              sourceId: Value(row.sourceId),
              sourceName: Value(row.sourceName),
              sourceType: Value(row.sourceType),
              destinationId: Value(row.destinationId),
              destinationName: Value(row.destinationName),
              destinationType: Value(row.destinationType),
              categoryId: Value(row.categoryId),
              categoryName: Value(row.categoryName),
              description: row.description,
              notes: Value(row.notes),
              tagsJson: Value(row.tags.isNotEmpty ? jsonEncode(row.tags) : null),
              reconciled: const Value(false),
              isDeleted: const Value(false),
              syncState: const Value(SyncStates.pendingCreate),
              createdAt: now,
              updatedAt: now,
            ),
          );
          queueInserts.add(
            SyncQueueCompanion.insert(
              id: _uuid.v4(),
              entityType: SyncEntityTypes.transaction,
              entityLocalId: localId,
              operation: SyncStates.pendingCreate,
              payloadJson: payloadJson,
              status: const Value(SyncQueueStatus.pending),
              attempts: const Value(0),
              externalId: Value(externalId),
              createdAt: now,
              updatedAt: now,
            ),
          );
          applySignedAccountDeltaFields(
            balanceDeltas,
            type: row.type,
            amountMinor: row.amountMinor,
            sourceId: row.sourceId,
            destinationId: row.destinationId,
            multiplier: 1,
          );
          insertedCount++;
        } else if (row.action == CsvImportAction.update) {
          final existing = row.matchedExisting;
          if (existing == null) continue;
          applySignedAccountDelta(balanceDeltas, tx: existing, multiplier: -1);
          applySignedAccountDeltaFields(
            balanceDeltas,
            type: row.type,
            amountMinor: row.amountMinor,
            sourceId: row.sourceId,
            destinationId: row.destinationId,
            multiplier: 1,
          );

          final preservedExternalId =
              (existing.externalId != null && existing.externalId!.isNotEmpty)
                  ? existing.externalId!
                  : existing.localId;
          final isSyncedBefore =
              existing.remoteId != null && existing.remoteId!.isNotEmpty;
          final nextSyncState = isSyncedBefore
              ? SyncStates.pendingUpdate
              : SyncStates.pendingCreate;

          final mergedTags = _mergeTags(existing.tagsJson, row.tags);

          await (_db.update(_db.transactions)
                ..where((t) => t.localId.equals(existing.localId)))
              .write(
            TransactionsCompanion(
              externalId: Value(preservedExternalId),
              type: Value(row.type),
              date: Value(row.date),
              amountMinor: Value(row.amountMinor),
              currencyCode: Value(row.currencyCode ?? plan.currencyCode),
              currencySymbol: Value(row.currencySymbol),
              currencyDecimalPlaces: Value(row.currencyDecimalPlaces),
              sourceId: Value(row.sourceId),
              sourceName: Value(row.sourceName),
              sourceType: Value(row.sourceType),
              destinationId: Value(row.destinationId),
              destinationName: Value(row.destinationName),
              destinationType: Value(row.destinationType),
              categoryId: Value(row.categoryId),
              categoryName: Value(row.categoryName),
              description: Value(row.description),
              notes: Value(row.notes),
              tagsJson: mergedTags.isNotEmpty
                  ? Value(jsonEncode(mergedTags))
                  : const Value.absent(),
              syncState: Value(nextSyncState),
              lastError: const Value(null),
              updatedAt: Value(now),
            ),
          );

          final payloadJson = _buildQueuePayloadJson(
            row: row,
            externalId: preservedExternalId,
            transactionJournalId: existing.transactionJournalId,
            currencyCode: row.currencyCode ?? plan.currencyCode,
            decimalPlaces: row.currencyDecimalPlaces,
            applyRules: nextSyncState == SyncStates.pendingCreate,
            tags: mergedTags,
          );

          final existingQueueRows = await (_db.select(_db.syncQueue)
                ..where(
                  (q) =>
                      q.entityType.equals(SyncEntityTypes.transaction) &
                      q.entityLocalId.equals(existing.localId) &
                      q.operation.equals(nextSyncState) &
                      q.status.isNotValue(SyncQueueStatus.completed),
                )
                ..orderBy([
                  (q) => OrderingTerm(
                        expression: q.updatedAt,
                        mode: OrderingMode.desc,
                      ),
                ]))
              .get();

          if (existingQueueRows.isNotEmpty) {
            final reusable = existingQueueRows.first;
            if (existingQueueRows.length > 1) {
              final staleIds =
                  existingQueueRows.skip(1).map((r) => r.id).toList();
              await (_db.delete(_db.syncQueue)
                    ..where((q) => q.id.isIn(staleIds)))
                  .go();
            }
            await (_db.update(_db.syncQueue)
                  ..where((q) => q.id.equals(reusable.id)))
                .write(
              SyncQueueCompanion(
                payloadJson: Value(payloadJson),
                status: const Value(SyncQueueStatus.pending),
                lastError: const Value(null),
                lastStatusCode: const Value(null),
                externalId: Value(preservedExternalId),
                remoteId: Value(existing.remoteId),
                transactionJournalId: Value(existing.transactionJournalId),
                updatedAt: Value(now),
                nextRetryAt: const Value(null),
              ),
            );
          } else {
            queueInserts.add(
              SyncQueueCompanion.insert(
                id: _uuid.v4(),
                entityType: SyncEntityTypes.transaction,
                entityLocalId: existing.localId,
                operation: nextSyncState,
                payloadJson: payloadJson,
                status: const Value(SyncQueueStatus.pending),
                attempts: const Value(0),
                externalId: Value(preservedExternalId),
                remoteId: Value(existing.remoteId),
                transactionJournalId: Value(existing.transactionJournalId),
                createdAt: now,
                updatedAt: now,
              ),
            );
          }
          updatedCount++;
        }
      }

      if (txInserts.isNotEmpty || queueInserts.isNotEmpty) {
        await _db.batch((batch) {
          if (txInserts.isNotEmpty) {
            batch.insertAll(_db.transactions, txInserts);
          }
          if (queueInserts.isNotEmpty) {
            batch.insertAll(_db.syncQueue, queueInserts);
          }
        });
      }

      if (balanceDeltas.isNotEmpty) {
        final touchedIds = balanceDeltas.keys.toList();
        final touchedAccounts = await (_db.select(_db.accounts)
              ..where((a) => a.id.isIn(touchedIds)))
            .get();
        for (final acc in touchedAccounts) {
          final delta = balanceDeltas[acc.id] ?? 0;
          if (delta == 0) continue;
          await (_db.update(_db.accounts)..where((a) => a.id.equals(acc.id)))
              .write(
            AccountsCompanion(
              currentBalanceMinor: Value(acc.currentBalanceMinor + delta),
              pcCurrentBalanceMinor: acc.pcCurrentBalanceMinor != null
                  ? Value(acc.pcCurrentBalanceMinor! + delta)
                  : const Value.absent(),
            ),
          );
        }
      }

      return CsvImportResultEntity(
        insertedCount: insertedCount,
        updatedCount: updatedCount,
        unchangedCount: plan.unchangedCount,
        skippedCount: plan.skippedCount,
      );
    });
  }

  Future<CsvImportPlan> _buildCsvImportPlan(String rawCsv) async {
    final settingsRows = await _db.select(_db.appSettings).get();
    final settings = <String, String>{
      for (final row in settingsRows) row.key: row.value,
    };
    final config = await getCsvImportConfig();
    final currencies = await _db.select(_db.currencies).get();
    final currencyDecimalsByCode = <String, int>{
      for (final c in currencies) c.code.toUpperCase(): c.decimalPlaces,
    };
    final currencySymbolsByCode = <String, String>{
      for (final c in currencies) c.code.toUpperCase(): c.symbol,
    };
    final accounts = await _db.select(_db.accounts).get();
    final categories = await _db.select(_db.categories).get();
    final existingTransactions = await (_db.select(_db.transactions)
          ..where((t) => t.isDeleted.equals(false)))
        .get();

    final currencyCode = settings[StorageKeys.primaryCurrencyCode] ??
        AppConstants.fallbackCurrencyCode;
    final currencySymbol = settings[StorageKeys.primaryCurrencySymbol] ??
        AppConstants.fallbackCurrencySymbol;
    final decimalPlaces = int.tryParse(
          settings[StorageKeys.primaryCurrencyDecimals] ?? '',
        ) ??
        AppConstants.defaultDecimalPlaces;

    return CsvImporter.parseAndPlan(
      rawCsv: rawCsv,
      accounts: accounts,
      categories: categories,
      existingTransactions: existingTransactions,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      currencyDecimalPlaces: decimalPlaces,
      config: config,
      currencyDecimalsByCode: currencyDecimalsByCode,
      currencySymbolsByCode: currencySymbolsByCode,
    );
  }

  static List<String> _mergeTags(String? existingTagsJson, List<String> newTags) {
    final existing = <String>[];
    if (existingTagsJson != null && existingTagsJson.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(existingTagsJson);
        if (decoded is List) {
          for (final raw in decoded) {
            existing.add(raw.toString());
          }
        }
      } on FormatException {
        // Ignore malformed legacy tagsJson cleanly.
      }
    }
    return FireflyTextUtils.clampTags(<String>[...existing, ...newTags]);
  }

  static String _buildQueuePayloadJson({
    required CsvImportPlannedRow row,
    required String externalId,
    String? transactionJournalId,
    required String currencyCode,
    required int decimalPlaces,
    required bool applyRules,
    required List<String> tags,
  }) {
    final isReconciliation = row.type == TransactionTypes.reconciliation;
    final hasSourceId = row.sourceId != null && row.sourceId!.isNotEmpty;
    final hasDestId = row.destinationId != null && row.destinationId!.isNotEmpty;
    final safeSourceName = FireflyTextUtils.clampShortName(row.sourceName);
    final safeDestName = FireflyTextUtils.clampShortName(row.destinationName);
    final safeExternalId = FireflyTextUtils.clampShortName(externalId);
    final safeCategory = row.categoryName == null
        ? ''
        : FireflyTextUtils.clampCategoryName(row.categoryName!);
    final safeNotes =
        row.notes == null ? '' : FireflyTextUtils.clampNotes(row.notes!);
    final safeTags = FireflyTextUtils.clampTags(tags);

    final split = <String, dynamic>{
      'type': row.type,
      'date': row.date.toUtc().toIso8601String(),
      'amount': MoneyUtils.toApiDecimalString(
        row.amountMinor.abs(),
        decimalPlaces: decimalPlaces,
      ),
      'description': FireflyTextUtils.clampDescription(row.description),
      'currency_code': currencyCode,
      if (safeExternalId.isNotEmpty) 'external_id': safeExternalId,
      if (transactionJournalId != null && transactionJournalId.isNotEmpty)
        'transaction_journal_id': transactionJournalId,
      if (hasSourceId) 'source_id': row.sourceId,
      // Omit reconciliation counterparty name when id is absent so Firefly III auto-creates it.
      if (safeSourceName.isNotEmpty && (!isReconciliation || hasSourceId))
        'source_name': safeSourceName,
      if (hasDestId) 'destination_id': row.destinationId,
      if (safeDestName.isNotEmpty && (!isReconciliation || hasDestId))
        'destination_name': safeDestName,
      if (!isReconciliation && safeCategory.isNotEmpty)
        'category_name': safeCategory,
      if (safeNotes.isNotEmpty) 'notes': safeNotes,
      if (safeTags.isNotEmpty) 'tags': safeTags,
    };

    return jsonEncode(<String, dynamic>{
      'error_if_duplicate_hash': false,
      'apply_rules': applyRules,
      'fire_webhooks': false,
      'transactions': <Map<String, dynamic>>[split],
    });
  }

  static String _formatTimestamp(DateTime dt) {
    final u = dt.toUtc();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${u.year}${two(u.month)}${two(u.day)}_${two(u.hour)}${two(u.minute)}${two(u.second)}';
  }
}
