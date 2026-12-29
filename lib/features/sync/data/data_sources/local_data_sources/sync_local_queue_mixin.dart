part of 'sync_local_data_source.dart';

mixin _SyncLocalQueueMixin implements SyncLocalDataSource {
  AppDatabase get _db;

  @override
  Future<List<SyncQueueData>> getAllQueueItems() {
    return (_db.select(_db.syncQueue)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  @override
  Future<List<SyncQueueData>> getPendingQueueItems({DateTime? now}) {
    final cutoff = (now ?? DateTime.now().toUtc());
    return (_db.select(_db.syncQueue)
          ..where(
            (t) =>
                (t.status.equals(SyncQueueStatus.pending) |
                    t.status.equals(SyncQueueStatus.inProgress)) &
                (t.nextRetryAt.isNull() |
                    t.nextRetryAt.isSmallerOrEqualValue(cutoff)),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  @override
  Future<SyncQueueData?> getQueueItemById(String id) {
    return (_db.select(_db.syncQueue)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  @override
  Future<({int pending, int failed, int creates, int updates, int deletes})> getSyncCounts() async {
    final rows = await _db.select(_db.syncQueue).get();
    var pending = 0;
    var failed = 0;
    var creates = 0;
    var updates = 0;
    var deletes = 0;
    for (final row in rows) {
      final isPending = row.status == SyncQueueStatus.pending || row.status == SyncQueueStatus.inProgress;
      if (isPending) {
        pending++;
      } else if (row.status == SyncQueueStatus.failed) {
        failed++;
      }
      if (isPending || row.status == SyncQueueStatus.failed) {
        switch (row.operation) {
          case SyncStates.pendingCreate:
            creates++;
          case SyncStates.pendingUpdate:
            updates++;
          case SyncStates.pendingDelete:
            deletes++;
        }
      }
    }
    return (
      pending: pending,
      failed: failed,
      creates: creates,
      updates: updates,
      deletes: deletes,
    );
  }

  @override
  Future<void> markQueueInProgress(String id) {
    return (_db.update(_db.syncQueue)..where((t) => t.id.equals(id))).write(
      SyncQueueCompanion(
        status: const Value(SyncQueueStatus.inProgress),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> markQueueCompleted(
    String id, {
    String? remoteId,
    String? transactionJournalId,
  }) {
    return (_db.update(_db.syncQueue)..where((t) => t.id.equals(id))).write(
      SyncQueueCompanion(
        status: const Value(SyncQueueStatus.completed),
        lastError: const Value(null),
        lastStatusCode: const Value(null),
        remoteId: remoteId != null ? Value(remoteId) : const Value.absent(),
        transactionJournalId: transactionJournalId != null ? Value(transactionJournalId) : const Value.absent(),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> markQueuePendingFailure(
    String id, {
    required int attempts,
    required String error,
    int? statusCode,
    DateTime? now,
  }) {
    final timestamp = (now ?? DateTime.now().toUtc());
    final shift = (attempts - 1).clamp(0, 6);
    final delaySeconds = math.min(300, 5 * (1 << shift));
    return (_db.update(_db.syncQueue)..where((t) => t.id.equals(id))).write(
      SyncQueueCompanion(
        status: const Value(SyncQueueStatus.pending),
        attempts: Value(attempts),
        lastError: Value(error),
        lastStatusCode: Value(statusCode),
        nextRetryAt: Value(timestamp.add(Duration(seconds: delaySeconds))),
        updatedAt: Value(timestamp),
      ),
    );
  }

  @override
  Future<void> markQueueFailed(
    String id, {
    required int attempts,
    required String error,
    int? statusCode,
  }) {
    return (_db.update(_db.syncQueue)..where((t) => t.id.equals(id))).write(
      SyncQueueCompanion(
        status: const Value(SyncQueueStatus.failed),
        attempts: Value(attempts),
        lastError: Value(error),
        lastStatusCode: Value(statusCode),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> resetQueueItemToPending(String id) async {
    await _db.transaction(() async {
      final item = await getQueueItemById(id);
      if (item == null) return;

      final now = DateTime.now().toUtc();
      await (_db.update(_db.syncQueue)..where((t) => t.id.equals(id))).write(
        SyncQueueCompanion(
          status: const Value(SyncQueueStatus.pending),
          lastError: const Value(null),
          lastStatusCode: const Value(null),
          nextRetryAt: const Value(null),
          updatedAt: Value(now),
        ),
      );

      if (item.entityType == SyncEntityTypes.transaction) {
        final nextState = switch (item.operation) {
          SyncStates.pendingCreate => SyncStates.pendingCreate,
          SyncStates.pendingUpdate => SyncStates.pendingUpdate,
          SyncStates.pendingDelete => SyncStates.pendingDelete,
          _ => SyncStates.pendingUpdate,
        };
        await (_db.update(_db.transactions)..where((t) => t.localId.equals(item.entityLocalId))).write(
          TransactionsCompanion(
            syncState: Value(nextState),
            lastError: const Value(null),
            updatedAt: Value(now),
          ),
        );
      }
    });
  }

  @override
  Future<void> discardQueueItem(String id) async {
    await _db.transaction(() async {
      final item = await getQueueItemById(id);
      if (item == null) return;

      final now = DateTime.now().toUtc();
      if (item.entityType == SyncEntityTypes.transaction) {
        final tx = await getTransactionByLocalId(item.entityLocalId);
        if (tx != null) {
          if (item.operation == SyncStates.pendingCreate && (tx.remoteId == null || tx.remoteId!.isEmpty)) {
            await (_db.delete(_db.transactions)..where((t) => t.localId.equals(tx.localId))).go();
          } else if (item.operation == SyncStates.pendingDelete) {
            await (_db.update(_db.transactions)..where((t) => t.localId.equals(tx.localId))).write(
              TransactionsCompanion(
                isDeleted: const Value(false),
                syncState: const Value(SyncStates.synced),
                lastError: const Value(null),
                updatedAt: Value(now),
              ),
            );
          } else if (item.operation == SyncStates.pendingUpdate) {
            await (_db.update(_db.transactions)..where((t) => t.localId.equals(tx.localId))).write(
              TransactionsCompanion(
                syncState: const Value(SyncStates.synced),
                lastError: const Value(null),
                updatedAt: Value(now),
              ),
            );
          }
        }
      } else if (item.entityType == SyncEntityTypes.category && item.operation == SyncStates.pendingCreate) {
        await (_db.delete(_db.categories)
              ..where((t) => t.id.equals(item.entityLocalId) & t.syncedAt.isNull()))
            .go();
      }

      await (_db.delete(_db.syncQueue)..where((t) => t.id.equals(id))).go();
    });
  }

  @override
  Future<String?> getSetting(String key) async {
    final row = await (_db.select(_db.appSettings)..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  @override
  Future<void> setSetting(String key, String value) {
    return _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: Value(key),
            value: Value(value),
            updatedAt: Value(DateTime.now().toUtc()),
          ),
        );
  }
}
