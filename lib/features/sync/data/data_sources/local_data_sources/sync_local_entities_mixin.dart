part of 'sync_local_data_source.dart';

mixin _SyncLocalEntitiesMixin implements SyncLocalDataSource {
  AppDatabase get _db;

  @override
  Future<void> upsertCurrencies(List<CurrenciesCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.currencies,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> upsertAccounts(List<AccountsCompanion> rows) async {
    if (rows.isEmpty) return;
    // Uses ON CONFLICT DO UPDATE so account_meta FK rows are never cascade-deleted.
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.accounts,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> upsertCategories(List<CategoriesCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.categories,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> upsertBudgets(List<BudgetsCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.budgets,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> pruneAccountsNotIn(Set<String> remoteIds) async {
    final dirtyTxRows = await (_db.select(_db.transactions)
          ..where((t) => t.syncState.equals(SyncStates.synced).not()))
        .get();
    final protectedIds = <String>{};
    for (final tx in dirtyTxRows) {
      if (tx.sourceId != null && tx.sourceId!.isNotEmpty) {
        protectedIds.add(tx.sourceId!);
      }
      if (tx.destinationId != null && tx.destinationId!.isNotEmpty) {
        protectedIds.add(tx.destinationId!);
      }
    }
    final keepIds = <String>{...remoteIds, ...protectedIds};
    if (keepIds.isEmpty) {
      await _db.delete(_db.accounts).go();
      return;
    }
    await (_db.delete(_db.accounts)..where((a) => a.id.isNotIn(keepIds))).go();
  }

  @override
  Future<void> pruneCategoriesNotIn(Set<String> remoteIds) async {
    final pendingQueueRows = await (_db.select(_db.syncQueue)
          ..where(
            (q) =>
                q.entityType.equals(SyncEntityTypes.category) &
                (q.status.equals(SyncQueueStatus.pending) |
                    q.status.equals(SyncQueueStatus.inProgress) |
                    q.status.equals(SyncQueueStatus.failed)),
          ))
        .get();
    final protectedIds = pendingQueueRows.map((q) => q.entityLocalId).toSet();
    final keepIds = <String>{...remoteIds, ...protectedIds};
    final query = _db.delete(_db.categories)
      ..where((c) => c.syncedAt.isNotNull() & c.id.like('local_%').not());
    if (keepIds.isNotEmpty) {
      query.where((c) => c.id.isNotIn(keepIds));
    }
    await query.go();
  }

  @override
  Future<void> upsertBills(List<BillsCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.bills,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> pruneBillsNotIn(Set<String> remoteIds) async {
    if (remoteIds.isEmpty) {
      await _db.delete(_db.bills).go();
      return;
    }
    await (_db.delete(_db.bills)..where((b) => b.id.isNotIn(remoteIds))).go();
  }

  @override
  Future<void> upsertPiggyBanks(List<PiggyBanksCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.piggyBanks,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> prunePiggyBanksNotIn(Set<String> remoteIds) async {
    if (remoteIds.isEmpty) {
      await _db.delete(_db.piggyBanks).go();
      return;
    }
    await (_db.delete(_db.piggyBanks)..where((p) => p.id.isNotIn(remoteIds))).go();
  }

  @override
  Future<void> upsertTags(List<TagsCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.tags,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> pruneTagsNotIn(Set<String> remoteIds) async {
    if (remoteIds.isEmpty) {
      await _db.delete(_db.tags).go();
      return;
    }
    await (_db.delete(_db.tags)..where((t) => t.id.isNotIn(remoteIds))).go();
  }

  @override
  Future<void> upsertJournalLinks(List<JournalLinksCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.journalLinks,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> pruneJournalLinksNotIn(Set<String> remoteIds) async {
    if (remoteIds.isEmpty) {
      await _db.delete(_db.journalLinks).go();
      return;
    }
    await (_db.delete(_db.journalLinks)..where((l) => l.id.isNotIn(remoteIds))).go();
  }

  @override
  Future<void> upsertRemoteAttachments(List<AttachmentsCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.transaction(() async {
      for (final row in rows) {
        final remoteId = row.remoteId.present ? row.remoteId.value : null;
        if (remoteId == null || remoteId.isEmpty) continue;
        final existing = await (_db.select(_db.attachments)
              ..where((a) => a.remoteId.equals(remoteId)))
            .getSingleOrNull();
        if (existing != null) {
          if (existing.syncState != SyncStates.synced) continue;
          await (_db.update(_db.attachments)
                ..where((a) => a.localId.equals(existing.localId)))
              .write(
            row.copyWith(
              localId: const Value.absent(),
              localPath: const Value.absent(),
            ),
          );
        } else {
          await _db.into(_db.attachments).insert(
                row,
                onConflict: DoUpdate((_) => row),
              );
        }
      }
    });
  }

  @override
  Future<void> pruneSyncedAttachmentsNotIn(
    Set<String> remoteIds, {
    Set<String> protectedRemoteIds = const <String>{},
  }) async {
    final keepIds = <String>{...remoteIds, ...protectedRemoteIds};
    final query = _db.delete(_db.attachments)
      ..where((a) => a.syncState.equals(SyncStates.synced));
    if (keepIds.isNotEmpty) {
      query.where((a) => a.remoteId.isNotIn(keepIds));
    }
    await query.go();
  }

  @override
  Future<Attachment?> getAttachmentByLocalId(String localId) {
    return (_db.select(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .getSingleOrNull();
  }

  @override
  Future<void> updateAttachmentAttachableId({
    required String localId,
    required String attachableId,
  }) {
    return (_db.update(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .write(
      AttachmentsCompanion(
        attachableId: Value(attachableId),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> markAttachmentRemoteCreated({
    required String queueItemId,
    required String localId,
    required String remoteId,
    String? downloadUrl,
  }) {
    final now = DateTime.now().toUtc();
    return _db.transaction(() async {
      await (_db.update(_db.attachments)
            ..where((a) => a.localId.equals(localId)))
          .write(
        AttachmentsCompanion(
          remoteId: Value(remoteId),
          downloadUrl: downloadUrl != null ? Value(downloadUrl) : const Value.absent(),
          updatedAt: Value(now),
        ),
      );
      await (_db.update(_db.syncQueue)..where((q) => q.id.equals(queueItemId)))
          .write(
        SyncQueueCompanion(
          remoteId: Value(remoteId),
          updatedAt: Value(now),
        ),
      );
    });
  }

  @override
  Future<void> completeAttachmentSync({
    required String queueItemId,
    required String localId,
    required String remoteId,
    String? downloadUrl,
  }) {
    final now = DateTime.now().toUtc();
    return _db.transaction(() async {
      await (_db.update(_db.attachments)
            ..where((a) => a.localId.equals(localId)))
          .write(
        AttachmentsCompanion(
          remoteId: Value(remoteId),
          downloadUrl: downloadUrl != null ? Value(downloadUrl) : const Value.absent(),
          syncState: const Value(SyncStates.synced),
          lastError: const Value(null),
          updatedAt: Value(now),
        ),
      );
      await markQueueCompleted(queueItemId, remoteId: remoteId);
    });
  }

  @override
  Future<void> markAttachmentFailed({
    required String localId,
    required String error,
  }) {
    return (_db.update(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .write(
      AttachmentsCompanion(
        syncState: const Value(SyncStates.failed),
        lastError: Value(error),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  @override
  Future<void> hardDeleteAttachment(String localId) {
    return (_db.delete(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .go();
  }

  @override
  Future<void> pruneBudgetsNotIn(Set<String> remoteIds) async {
    if (remoteIds.isEmpty) {
      await _db.delete(_db.budgets).go();
      return;
    }
    await (_db.delete(_db.budgets)..where((b) => b.id.isNotIn(remoteIds))).go();
  }

  @override
  Future<void> upsertBudgetLimits(List<BudgetLimitsCompanion> rows) async {
    if (rows.isEmpty) return;
    await _db.batch((batch) {
      for (final row in rows) {
        batch.insert(
          _db.budgetLimits,
          row,
          onConflict: DoUpdate((_) => row),
        );
      }
    });
  }

  @override
  Future<void> pruneBudgetLimitsInRangeNotIn({
    required DateTime start,
    required DateTime endExclusive,
    required Set<String> remoteIds,
  }) async {
    final query = _db.delete(_db.budgetLimits)
      ..where(
        (bl) =>
            bl.start.isBiggerOrEqualValue(start) &
            bl.start.isSmallerThanValue(endExclusive),
      );
    if (remoteIds.isNotEmpty) {
      query.where((bl) => bl.id.isNotIn(remoteIds));
    }
    await query.go();
  }

  @override
  Future<void> replaceTempCategory({
    required String tempLocalId,
    required CategoriesCompanion remoteRow,
  }) async {
    await _db.transaction(() async {
      await _db.into(_db.categories).insert(
            remoteRow,
            onConflict: DoUpdate((_) => remoteRow),
          );
      final remoteId = remoteRow.id.value;
      if (tempLocalId != remoteId) {
        await (_db.update(_db.transactions)..where((t) => t.categoryId.equals(tempLocalId))).write(
          TransactionsCompanion(
            categoryId: Value(remoteId),
            categoryName: remoteRow.name,
          ),
        );
        await (_db.delete(_db.categories)..where((t) => t.id.equals(tempLocalId))).go();
      }
    });
  }

  @override
  Future<void> completeCategorySync({
    required String queueItemId,
    required String tempLocalId,
    required CategoriesCompanion remoteRow,
  }) {
    return _db.transaction(() async {
      await replaceTempCategory(
        tempLocalId: tempLocalId,
        remoteRow: remoteRow,
      );
      await markQueueCompleted(
        queueItemId,
        remoteId: remoteRow.id.value,
      );
    });
  }
}
