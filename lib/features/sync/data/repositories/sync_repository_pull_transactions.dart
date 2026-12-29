part of 'sync_repository_impl.dart';

extension _SyncRepositoryPullTransactions on SyncRepositoryImpl {
  Future<int> _pullJournalLinks(DateTime syncedAt) async {
    final linkTypesById =
        <String, ({String name, String inward, String outward})>{};
    var typePage = 1;
    var typeTotalPages = 1;
    while (typePage <= typeTotalPages) {
      final typeJson = await _remote.getLinkTypes(page: typePage);
      typeTotalPages = SyncMappers.extractTotalPages(typeJson);
      final typeItems = SyncMappers.extractDataList(typeJson);
      if (typeItems.isEmpty) break;
      for (final item in typeItems) {
        final id = item['id']?.toString().trim();
        final attrs = item['attributes'];
        if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) continue;
        linkTypesById[id] = (
          name: attrs['name']?.toString() ?? 'Link',
          inward: attrs['inward']?.toString() ?? '',
          outward: attrs['outward']?.toString() ?? '',
        );
      }
      typePage++;
    }

    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getTransactionLinks(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <JournalLinksCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapJournalLink(
          item,
          syncedAt,
          linkTypesById: linkTypesById,
        );
        if (mapped == null) continue;
        if (seenIds.add(mapped.id.value)) {
          hasNewId = true;
        }
        rows.add(mapped);
      }

      if (!hasNewId) {
        completedCleanly = false;
        break;
      }
      await _local.upsertJournalLinks(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneJournalLinksNotIn(seenIds);
    }

    return count;
  }

  Future<int> _pullAttachments(
    DateTime syncedAt, {
    Set<String> protectedRemoteIds = const <String>{},
  }) async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getAttachments(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <AttachmentsCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapRemoteAttachment(item, syncedAt);
        if (mapped == null) continue;
        final rid = mapped.remoteId.value;
        if (rid != null && seenIds.add(rid)) {
          hasNewId = true;
        }
        rows.add(mapped);
      }

      if (!hasNewId) {
        completedCleanly = false;
        break;
      }
      await _local.upsertRemoteAttachments(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneSyncedAttachmentsNotIn(
        seenIds,
        protectedRemoteIds: protectedRemoteIds,
      );
    }

    return count;
  }

  Future<int> _pullTransactions(
    DateTime now, {
    required bool full,
    required Set<String> protectedRemoteIds,
  }) async {
    final lastFullRaw = await _local.getSetting(StorageKeys.lastFullSyncAt);
    final lastFullAt = lastFullRaw != null ? DateTime.tryParse(lastFullRaw) : null;
    final lastSyncedRaw = await _local.getSetting(StorageKeys.lastSyncedAt);
    final lastSyncedAt = lastSyncedRaw != null ? DateTime.tryParse(lastSyncedRaw) : null;

    final isIncremental = !full &&
        lastFullAt != null &&
        lastSyncedAt != null &&
        now.difference(lastFullAt) < const Duration(hours: 24);
    final startParam = isIncremental
        ? _formatApiDate(lastSyncedAt.subtract(const Duration(days: 14)))
        : null;

    final seenRemoteIds = <String>{};
    final seenJournalIds = <String>{};
    var count = 0;
    var completedCleanly = true;

    // Fetch standard transactions AND reconciliation rows (omitted unless type=reconciliation).
    for (final txType in const <String?>[null, TransactionTypes.reconciliation]) {
      var page = 1;
      var totalPages = 1;
      final passSeenGroupIds = <String>{};

      while (page <= totalPages) {
        final json = await _remote.getTransactions(
          page: page,
          limit: AppConstants.defaultPageLimit,
          start: startParam,
          type: txType,
        );
        totalPages = SyncMappers.extractTotalPages(json);
        final items = SyncMappers.extractDataList(json);
        if (items.isEmpty) break;

        final rows = <TransactionsCompanion>[];
        var hasNewId = false;

        for (final item in items) {
          final remoteId = item['id']?.toString().trim();
          if (remoteId == null || remoteId.isEmpty) continue;
          if (passSeenGroupIds.add(remoteId)) {
            hasNewId = true;
          }
          seenRemoteIds.add(remoteId);

          final attrs = item['attributes'];
          final splits = attrs is Map<String, dynamic> ? attrs['transactions'] : null;
          if (splits is! List || splits.isEmpty) continue;

          final existingByJournal = <String, ({String localId, DateTime createdAt})>{};
          final existingByExternal = <String, ({String localId, DateTime createdAt})>{};
          final dirtyJournals = <String>{};
          final dirtyExternals = <String>{};
          var dirtyFirst = false;

          final typedSplits = splits.whereType<Map<String, dynamic>>().toList();
          for (var i = 0; i < typedSplits.length; i++) {
            final split = typedSplits[i];
            final jid = split['transaction_journal_id']?.toString().trim();
            final ext = split['external_id']?.toString().trim();
            if (jid != null && jid.isNotEmpty) {
              seenJournalIds.add(jid);
            }
            final localMatch = await _local.findTransactionByRemoteOrExternal(
              remoteId: typedSplits.length == 1 ? remoteId : null,
              externalId: ext,
              transactionJournalId: jid,
            );
            if (localMatch == null) continue;
            if (SyncStates.isDirty(localMatch.syncState)) {
              if (jid != null && jid.isNotEmpty) dirtyJournals.add(jid);
              if (ext != null && ext.isNotEmpty) dirtyExternals.add(ext);
              if (i == 0) dirtyFirst = true;
              continue;
            }
            if (ext != null && ext.isNotEmpty) {
              existingByExternal[ext] = (
                localId: localMatch.localId,
                createdAt: localMatch.createdAt,
              );
            }
            if (jid != null && jid.isNotEmpty) {
              existingByJournal[jid] = (
                localId: localMatch.localId,
                createdAt: localMatch.createdAt,
              );
            } else if (i == 0) {
              existingByJournal['__first__'] = (
                localId: localMatch.localId,
                createdAt: localMatch.createdAt,
              );
            }
          }

          final mappedSplits = SyncMappers.mapRemoteTransactionSplits(
            item,
            now: now,
            existingLocalIdByJournal: existingByJournal,
            existingLocalIdByExternal: existingByExternal,
          );
          for (var i = 0; i < mappedSplits.length; i++) {
            final row = mappedSplits[i];
            final jid = row.transactionJournalId.value?.trim();
            final ext = row.externalId.value?.trim();
            final isDirty = (jid != null && dirtyJournals.contains(jid)) ||
                (ext != null && dirtyExternals.contains(ext)) ||
                (i == 0 && dirtyFirst);
            if (!isDirty) {
              rows.add(row);
            }
          }
        }

        if (!hasNewId) {
          completedCleanly = false;
          break;
        }
        await _local.upsertRemoteTransactions(rows);
        count += rows.length;
        page++;
      }
      if (!completedCleanly) break;
    }

    if (!isIncremental && completedCleanly) {
      await _local.pruneSyncedTransactionsNotIn(
        seenRemoteIds,
        journalIds: seenJournalIds,
        protectedRemoteIds: protectedRemoteIds,
      );
      await _local.setSetting(
        StorageKeys.lastFullSyncAt,
        now.toUtc().toIso8601String(),
      );
    }

    return count;
  }
}
