import 'dart:convert';
import 'dart:io';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transaction_local_mappers.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_extras.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

part 'transactions_local_attachments.dart';
part 'transactions_local_queries.dart';
part 'transactions_local_splits.dart';

abstract class TransactionsLocalDataSource {
  Future<List<TransactionEntity>> getTransactions({TransactionFilter? filter});
  Future<int> countTransactions({TransactionFilter? filter});
  Future<TransactionEntity?> getTransactionById(String localId);
  Future<TransactionEntity> createTransaction(TransactionDraft draft);
  Future<List<TransactionEntity>> createSplitWithdrawal(
    List<TransactionDraft> drafts,
  );
  Future<List<TransactionEntity>> getSplitGroupByRemoteId(String remoteId);
  Future<List<TransactionEntity>> updateSplitWithdrawal({
    required String remoteId,
    required List<({String? localId, TransactionDraft draft})> lines,
  });
  Future<TransactionEntity> updateTransaction({
    required String localId,
    required TransactionDraft draft,
  });
  Future<void> deleteTransaction(String localId);
  Future<void> restoreTransaction(String localId);
  Future<EditorDefaults> getEditorDefaults();
  Future<List<EditorBudgetOption>> getBudgets();

  Future<List<String>> getTags();
  Future<RecordExtras> getRecordExtras(String journalId);
  Future<AttachmentItem> queueAttachmentUpload({
    required String journalId,
    required String sourceFilePath,
    required String filename,
    String? title,
  });
  Future<AttachmentItem?> getAttachmentByLocalId(String localId);
  Future<void> saveAttachmentLocalPath({
    required String localId,
    required String localPath,
  });
  Future<void> deleteAttachment(String localId);
  Future<LedgerSummary> getLedgerSummary();
  Future<int> getPriorNetMinor(DateTime beforeDate);
  Future<bool> getHideBalances();
  Future<void> setHideBalances(bool value);
  Future<({PeriodMode mode, bool showTotal, bool carryOver})>
      getRecordsDisplayPrefs();
  Future<void> setRecordsDisplayPrefs({
    required PeriodMode mode,
    required bool showTotal,
    required bool carryOver,
  });
}

class TransactionsLocalDataSourceImpl
    with
        _TransactionsLocalQueriesMixin,
        _TransactionsLocalAttachmentsMixin,
        _TransactionsLocalSplitsMixin
    implements TransactionsLocalDataSource {
  TransactionsLocalDataSourceImpl(this._db, this._uuid);

  @override
  final AppDatabase _db;
  @override
  final Uuid _uuid;

  @override
  Future<List<TransactionEntity>> getTransactions({
    TransactionFilter? filter,
  }) async {
    final rows = await buildFilteredTransactionsQuery(_db, filter).get();
    return rows.map(mapTransactionRowToEntity).toList();
  }

  @override
  Future<int> countTransactions({TransactionFilter? filter}) async {
    final q = filter?.copyWith(limit: null, cursor: null);
    final rows = await buildFilteredTransactionsQuery(_db, q).get();
    return rows.length;
  }

  @override
  Future<TransactionEntity?> getTransactionById(String localId) async {
    final row = await (_db.select(_db.transactions)
          ..where((t) => t.localId.equals(localId)))
        .getSingleOrNull();
    if (row == null) return null;
    return mapTransactionRowToEntity(row);
  }

  @override
  Future<TransactionEntity> createTransaction(TransactionDraft draft) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    final companion = buildTransactionInsertCompanion(
      localId: id,
      draft: draft,
      now: now,
    );
    final payloadJson = jsonEncode(
      buildFireflyTransactionPayload(externalId: id, draft: draft),
    );

    await _db.transaction(() async {
      await _db.into(_db.transactions).insert(companion);
      await _db.into(_db.syncQueue).insert(
            _newQueueRow(
              localId: id,
              operation: SyncStates.pendingCreate,
              payloadJson: payloadJson,
              externalId: id,
              now: now,
            ),
          );
      await _rememberLastUsed(draft, now);
    });

    final created = await getTransactionById(id);
    if (created == null) {
      throw StateError('Failed to load newly created transaction $id');
    }
    return created;
  }

  @override
  Future<TransactionEntity> updateTransaction({
    required String localId,
    required TransactionDraft draft,
  }) async {
    final now = DateTime.now();

    await _db.transaction(() async {
      final existing = await (_db.select(_db.transactions)
            ..where((t) => t.localId.equals(localId)))
          .getSingleOrNull();
      if (existing == null) return;

      final preservedExternalId =
          (existing.externalId != null && existing.externalId!.isNotEmpty)
              ? existing.externalId!
              : localId;
      final isSyncedBefore =
          existing.remoteId != null && existing.remoteId!.isNotEmpty;
      final nextSyncState =
          isSyncedBefore ? SyncStates.pendingUpdate : SyncStates.pendingCreate;

      await (_db.update(_db.transactions)
            ..where((t) => t.localId.equals(localId)))
          .write(
        buildTransactionUpdateCompanion(
          preservedExternalId: preservedExternalId,
          draft: draft,
          nextSyncState: nextSyncState,
          now: now,
        ),
      );

      final payload = buildFireflyTransactionPayload(
        externalId: preservedExternalId,
        transactionJournalId: existing.transactionJournalId,
        draft: draft,
      );
      final initialPrevSnapshot = isSyncedBefore
          ? <String, dynamic>{
              'type': existing.type,
              'amount_minor': existing.amountMinor,
              'source_id': existing.sourceId,
              'destination_id': existing.destinationId,
            }
          : null;

      await _upsertActiveQueueRow(
        localId: localId,
        operation: nextSyncState,
        payloadJson: jsonEncode(payload),
        externalId: preservedExternalId,
        remoteId: existing.remoteId,
        transactionJournalId: existing.transactionJournalId,
        now: now,
        initialPrevSnapshot: initialPrevSnapshot,
      );

      await _rememberLastUsed(draft, now);
    });

    final updated = await getTransactionById(localId);
    if (updated == null) {
      throw StateError('Failed to load updated transaction $localId');
    }
    return updated;
  }

  @override
  Future<void> deleteTransaction(String localId) async {
    final now = DateTime.now();

    await _db.transaction(() async {
      final existing = await (_db.select(_db.transactions)
            ..where((t) => t.localId.equals(localId)))
          .getSingleOrNull();
      if (existing == null) return;

      final hasRemoteId =
          existing.remoteId != null && existing.remoteId!.isNotEmpty;

      await (_db.update(_db.transactions)
            ..where((t) => t.localId.equals(localId)))
          .write(
        TransactionsCompanion(
          isDeleted: const Value(true),
          syncState: Value(
            hasRemoteId ? SyncStates.pendingDelete : SyncStates.synced,
          ),
          lastError: const Value(null),
          updatedAt: Value(now),
        ),
      );

      if (!hasRemoteId) {
        await (_db.delete(_db.syncQueue)
              ..where((q) =>
                  q.entityType.equals(SyncEntityTypes.transaction) &
                  q.entityLocalId.equals(localId)))
            .go();
        return;
      }

      await (_db.delete(_db.syncQueue)
            ..where((q) =>
                q.entityType.equals(SyncEntityTypes.transaction) &
                q.entityLocalId.equals(localId) &
                q.status.isNotValue(SyncQueueStatus.completed)))
          .go();

      final payloadJson = jsonEncode(<String, dynamic>{
        'remote_id': existing.remoteId,
        'external_id': existing.externalId,
        'transaction_journal_id': existing.transactionJournalId,
      });
      await _db.into(_db.syncQueue).insert(
            _newQueueRow(
              localId: localId,
              operation: SyncStates.pendingDelete,
              payloadJson: payloadJson,
              externalId: existing.externalId,
              remoteId: existing.remoteId,
              transactionJournalId: existing.transactionJournalId,
              now: now,
            ),
          );
    });
  }

  @override
  Future<void> restoreTransaction(String localId) async {
    final now = DateTime.now();
    await _db.transaction(() async {
      final existing = await (_db.select(_db.transactions)
            ..where((t) => t.localId.equals(localId)))
          .getSingleOrNull();
      if (existing == null || !existing.isDeleted) return;

      final isSyncedRemote =
          existing.remoteId != null && existing.remoteId!.isNotEmpty;

      // Remove non-completed queued pending_delete entries if any.
      await (_db.delete(_db.syncQueue)
            ..where((q) =>
                q.entityType.equals(SyncEntityTypes.transaction) &
                q.entityLocalId.equals(localId) &
                q.operation.equals(SyncStates.pendingDelete) &
                q.status.isNotValue(SyncQueueStatus.completed)))
          .go();

      await (_db.update(_db.transactions)
            ..where((t) => t.localId.equals(localId)))
          .write(
        TransactionsCompanion(
          isDeleted: const Value(false),
          syncState: Value(
            isSyncedRemote ? SyncStates.synced : SyncStates.pendingCreate,
          ),
          lastError: const Value(null),
          updatedAt: Value(now),
        ),
      );

      if (!isSyncedRemote) {
        final externalId = existing.externalId ?? localId;
        final payloadJson = jsonEncode(
          buildFireflyTransactionPayload(
            externalId: externalId,
            transactionJournalId: existing.transactionJournalId,
            draft: transactionDraftFromRow(existing),
          ),
        );
        await _upsertActiveQueueRow(
          localId: localId,
          operation: SyncStates.pendingCreate,
          payloadJson: payloadJson,
          externalId: externalId,
          remoteId: null,
          transactionJournalId: existing.transactionJournalId,
          now: now,
        );
      }
    });
  }

  Future<void> _upsertActiveQueueRow({
    required String localId,
    required String operation,
    required String payloadJson,
    required String externalId,
    required String? remoteId,
    required String? transactionJournalId,
    required DateTime now,
    Map<String, dynamic>? initialPrevSnapshot,
  }) async {
    final activeQueueRows = await (_db.select(_db.syncQueue)
          ..where((q) =>
              q.entityType.equals(SyncEntityTypes.transaction) &
              q.entityLocalId.equals(localId) &
              q.operation.equals(operation) &
              q.status.isNotValue(SyncQueueStatus.completed))
          ..orderBy([
            (q) => OrderingTerm(
                  expression: q.updatedAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .get();

    var finalPayloadJson = payloadJson;
    if (operation == SyncStates.pendingUpdate && initialPrevSnapshot != null) {
      final decoded = jsonDecode(payloadJson) as Map<String, dynamic>;
      Map<String, dynamic>? preservedPrev;
      if (activeQueueRows.isNotEmpty) {
        preservedPrev = _extractAmberflyPrev(activeQueueRows.first.payloadJson);
      }
      decoded['_amberfly_prev'] = preservedPrev ?? initialPrevSnapshot;
      finalPayloadJson = jsonEncode(decoded);
    }

    if (activeQueueRows.isNotEmpty) {
      final reusableRow = activeQueueRows.first;
      if (activeQueueRows.length > 1) {
        final staleIds = activeQueueRows.skip(1).map((r) => r.id).toList();
        await (_db.delete(_db.syncQueue)..where((q) => q.id.isIn(staleIds)))
            .go();
      }
      await (_db.update(_db.syncQueue)
            ..where((q) => q.id.equals(reusableRow.id)))
          .write(
        SyncQueueCompanion(
          payloadJson: Value(finalPayloadJson),
          status: const Value(SyncQueueStatus.pending),
          lastError: const Value(null),
          lastStatusCode: const Value(null),
          externalId: Value(externalId),
          remoteId: remoteId != null ? Value(remoteId) : const Value.absent(),
          transactionJournalId: Value(transactionJournalId),
          updatedAt: Value(now),
          nextRetryAt: const Value(null),
        ),
      );
    } else {
      await _db.into(_db.syncQueue).insert(
            _newQueueRow(
              localId: localId,
              operation: operation,
              payloadJson: finalPayloadJson,
              externalId: externalId,
              remoteId: remoteId,
              transactionJournalId: transactionJournalId,
              now: now,
            ),
          );
    }
  }

  Map<String, dynamic>? _extractAmberflyPrev(String rawPayload) {
    try {
      final decoded = jsonDecode(rawPayload);
      if (decoded is Map<String, dynamic>) {
        final prev = decoded['_amberfly_prev'];
        if (prev is Map<String, dynamic>) return prev;
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  @override
  SyncQueueCompanion _newQueueRow({
    required String localId,
    required String operation,
    required String payloadJson,
    String? externalId,
    String? remoteId,
    String? transactionJournalId,
    required DateTime now,
  }) =>
      SyncQueueCompanion.insert(
        id: _uuid.v4(),
        entityType: SyncEntityTypes.transaction,
        entityLocalId: localId,
        operation: operation,
        payloadJson: payloadJson,
        status: const Value(SyncQueueStatus.pending),
        attempts: const Value(0),
        externalId: Value(externalId),
        remoteId: Value(remoteId),
        transactionJournalId: Value(transactionJournalId),
        createdAt: now,
        updatedAt: now,
      );

  @override
  Future<void> _rememberLastUsed(TransactionDraft draft, DateTime now) async {
    await _upsertSetting(StorageKeys.lastUsedTransactionType, draft.type, now);
    if (draft.sourceId != null && draft.sourceId!.isNotEmpty) {
      await _upsertSetting(
        StorageKeys.lastUsedSourceAccountId,
        draft.sourceId!,
        now,
      );
    }
    if (draft.destinationId != null && draft.destinationId!.isNotEmpty) {
      await _upsertSetting(
        StorageKeys.lastUsedDestinationAccountId,
        draft.destinationId!,
        now,
      );
    }
    if (draft.categoryId != null && draft.categoryId!.isNotEmpty) {
      await _upsertSetting(
        StorageKeys.lastUsedCategoryId,
        draft.categoryId!,
        now,
      );
    }
  }
}
