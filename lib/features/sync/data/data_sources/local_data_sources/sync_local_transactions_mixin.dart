part of 'sync_local_data_source.dart';

mixin _SyncLocalTransactionsMixin implements SyncLocalDataSource {
  AppDatabase get _db;

  @override
  Future<Transaction?> getTransactionByLocalId(String localId) {
    return (_db.select(_db.transactions)..where((t) => t.localId.equals(localId))).getSingleOrNull();
  }

  @override
  Future<Transaction?> findTransactionByRemoteOrExternal({
    String? remoteId,
    String? externalId,
    String? transactionJournalId,
  }) async {
    if (externalId != null && externalId.isNotEmpty) {
      final byExternal = await (_db.select(_db.transactions)..where((t) => t.externalId.equals(externalId)))
          .get();
      if (byExternal.isNotEmpty) return byExternal.first;
    }
    if (transactionJournalId != null && transactionJournalId.isNotEmpty) {
      final byJournal = await (_db.select(_db.transactions)
            ..where((t) => t.transactionJournalId.equals(transactionJournalId)))
          .get();
      if (byJournal.isNotEmpty) return byJournal.first;
      return null;
    }
    if (remoteId != null && remoteId.isNotEmpty) {
      final byRemote = await (_db.select(_db.transactions)..where((t) => t.remoteId.equals(remoteId)))
          .get();
      if (byRemote.isNotEmpty) return byRemote.first;
    }
    return null;
  }

  @override
  Future<void> markTransactionSynced({
    required String localId,
    required String remoteId,
    String? transactionJournalId,
    TransactionsCompanion? hydratedFields,
  }) {
    final base = hydratedFields ?? const TransactionsCompanion();
    return (_db.update(_db.transactions)..where((t) => t.localId.equals(localId))).write(
      base.copyWith(
        remoteId: Value(remoteId),
        transactionJournalId: transactionJournalId != null ? Value(transactionJournalId) : const Value.absent(),
        syncState: const Value(SyncStates.synced),
        lastError: const Value(null),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  static final RegExp _numericJournalId = RegExp(r'^\d+$');

  Future<void> _remapAttachmentsForTransaction({
    required String localId,
    String? externalId,
    required String transactionJournalId,
  }) async {
    final jid = transactionJournalId.trim();
    if (jid.isEmpty || !_numericJournalId.hasMatch(jid)) return;
    final ext = externalId?.trim();
    final hasExt = ext != null && ext.isNotEmpty;
    await (_db.update(_db.attachments)
          ..where(
            (a) =>
                a.attachableType.equals('TransactionJournal') &
                (a.attachableId.equals(localId) |
                    (hasExt
                        ? a.attachableId.equals(ext)
                        : const Constant(false))),
          ))
        .write(
      AttachmentsCompanion(
        attachableId: Value(jid),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> completeTransactionSync({
    required String queueItemId,
    required String localId,
    required String remoteId,
    String? transactionJournalId,
    TransactionsCompanion? hydratedFields,
  }) {
    return _db.transaction(() async {
      await markTransactionSynced(
        localId: localId,
        remoteId: remoteId,
        transactionJournalId: transactionJournalId,
        hydratedFields: hydratedFields,
      );
      if (transactionJournalId != null && transactionJournalId.trim().isNotEmpty) {
        final row = await (_db.select(_db.transactions)
              ..where((t) => t.localId.equals(localId)))
            .getSingleOrNull();
        await _remapAttachmentsForTransaction(
          localId: localId,
          externalId: row?.externalId,
          transactionJournalId: transactionJournalId,
        );
      }
      await markQueueCompleted(
        queueItemId,
        remoteId: remoteId,
        transactionJournalId: transactionJournalId,
      );
    });
  }

  @override
  Future<void> completeSplitTransactionSync({
    required String queueItemId,
    required String remoteId,
    required Map<String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})> byExternalId,
    String? primaryJournalId,
  }) {
    return _db.transaction(() async {
      final now = DateTime.now().toUtc();
      for (final entry in byExternalId.entries) {
        final base = entry.value.hydratedFields ?? const TransactionsCompanion();
        final journalId = entry.value.transactionJournalId;
        final matchingRows = await (_db.select(_db.transactions)
              ..where((t) => t.externalId.equals(entry.key)))
            .get();
        await (_db.update(_db.transactions)..where((t) => t.externalId.equals(entry.key))).write(
          base.copyWith(
            remoteId: Value(remoteId),
            transactionJournalId: journalId != null ? Value(journalId) : const Value.absent(),
            syncState: const Value(SyncStates.synced),
            lastError: const Value(null),
            updatedAt: Value(now),
          ),
        );
        if (journalId != null && journalId.trim().isNotEmpty) {
          for (final row in matchingRows) {
            await _remapAttachmentsForTransaction(
              localId: row.localId,
              externalId: entry.key,
              transactionJournalId: journalId,
            );
          }
          if (matchingRows.isEmpty) {
            await _remapAttachmentsForTransaction(
              localId: entry.key,
              externalId: entry.key,
              transactionJournalId: journalId,
            );
          }
        }
      }
      await markQueueCompleted(
        queueItemId,
        remoteId: remoteId,
        transactionJournalId: primaryJournalId,
      );
    });
  }

  @override
  Future<void> completeSplitTransactionUpdate({
    required String queueItemId,
    required String remoteId,
    required Map<String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})> byExternalId,
    required List<String> removedLocalIds,
    String? primaryJournalId,
  }) {
    return _db.transaction(() async {
      final now = DateTime.now().toUtc();
      for (final entry in byExternalId.entries) {
        final base = entry.value.hydratedFields ?? const TransactionsCompanion();
        final journalId = entry.value.transactionJournalId;
        final matchingRows = await (_db.select(_db.transactions)
              ..where((t) => t.externalId.equals(entry.key)))
            .get();
        await (_db.update(_db.transactions)..where((t) => t.externalId.equals(entry.key))).write(
          base.copyWith(
            remoteId: Value(remoteId),
            transactionJournalId: journalId != null ? Value(journalId) : const Value.absent(),
            isDeleted: const Value(false),
            syncState: const Value(SyncStates.synced),
            lastError: const Value(null),
            updatedAt: Value(now),
          ),
        );
        if (journalId != null && journalId.trim().isNotEmpty) {
          for (final row in matchingRows) {
            await _remapAttachmentsForTransaction(
              localId: row.localId,
              externalId: entry.key,
              transactionJournalId: journalId,
            );
          }
          if (matchingRows.isEmpty) {
            await _remapAttachmentsForTransaction(
              localId: entry.key,
              externalId: entry.key,
              transactionJournalId: journalId,
            );
          }
        }
      }
      if (removedLocalIds.isNotEmpty) {
        await (_db.delete(_db.transactions)..where((t) => t.localId.isIn(removedLocalIds))).go();
      }
      await markQueueCompleted(
        queueItemId,
        remoteId: remoteId,
        transactionJournalId: primaryJournalId,
      );
    });
  }

  @override
  Future<void> markTransactionFailed({
    required String localId,
    required String error,
  }) {
    return (_db.update(_db.transactions)..where((t) => t.localId.equals(localId))).write(
      TransactionsCompanion(
        syncState: const Value(SyncStates.failed),
        lastError: Value(error),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> acceptServerTransaction({
    required String queueItemId,
    required String localId,
    required TransactionsCompanion serverRow,
  }) {
    return _db.transaction(() async {
      final resolvedLocalId = serverRow.localId.present ? serverRow.localId.value : localId;
      await _db.into(_db.transactions).insert(
            serverRow,
            onConflict: DoUpdate((_) => serverRow),
          );
      if (resolvedLocalId != localId) {
        await (_db.delete(_db.transactions)..where((t) => t.localId.equals(localId))).go();
      }
      await markQueueCompleted(
        queueItemId,
        remoteId: serverRow.remoteId.present ? serverRow.remoteId.value : null,
        transactionJournalId: serverRow.transactionJournalId.present
            ? serverRow.transactionJournalId.value
            : null,
      );
    });
  }

  @override
  Future<void> acceptServerDeletedTransaction({
    required String queueItemId,
    required String localId,
  }) {
    return _db.transaction(() async {
      await hardDeleteTransaction(localId);
      await markQueueCompleted(queueItemId);
    });
  }

  @override
  Future<void> hardDeleteTransaction(String localId) {
    return (_db.delete(_db.transactions)..where((t) => t.localId.equals(localId))).go();
  }

  @override
  Future<void> upsertRemoteTransaction(TransactionsCompanion row) {
    return _db.into(_db.transactions).insertOnConflictUpdate(row);
  }

  @override
  Future<void> upsertRemoteTransactions(List<TransactionsCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.transactions,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> pruneSyncedTransactionsNotIn(
    Set<String> remoteIds, {
    Set<String> journalIds = const <String>{},
    Set<String> protectedRemoteIds = const <String>{},
  }) async {
    final rows = await (_db.select(_db.transactions)
          ..where(
            (t) =>
                t.syncState.equals(SyncStates.synced) &
                t.remoteId.isNotNull() &
                t.remoteId.equals('').not(),
          ))
        .get();
    final toDelete = <String>[];
    for (final row in rows) {
      final remoteId = row.remoteId ?? '';
      if (protectedRemoteIds.contains(remoteId)) continue;
      final jid = row.transactionJournalId?.trim();
      if (jid != null && jid.isNotEmpty && journalIds.isNotEmpty) {
        if (!journalIds.contains(jid)) {
          toDelete.add(row.localId);
        }
      } else if (!remoteIds.contains(remoteId)) {
        toDelete.add(row.localId);
      }
    }
    if (toDelete.isEmpty) return;
    await (_db.delete(_db.transactions)..where((t) => t.localId.isIn(toDelete))).go();
  }
}
