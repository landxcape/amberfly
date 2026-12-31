part of 'transactions_local_data_source.dart';

mixin _TransactionsLocalSplitsMixin {
  AppDatabase get _db;
  Uuid get _uuid;

  Future<TransactionEntity> createTransaction(TransactionDraft draft);
  SyncQueueCompanion _newQueueRow({
    required String localId,
    required String operation,
    required String payloadJson,
    String? externalId,
    String? remoteId,
    String? transactionJournalId,
    required DateTime now,
  });
  Future<void> _rememberLastUsed(TransactionDraft draft, DateTime now);

  Future<List<TransactionEntity>> createSplitWithdrawal(
    List<TransactionDraft> drafts,
  ) async {
    if (drafts.isEmpty) {
      throw ArgumentError('Split withdrawal requires at least one line.');
    }
    if (drafts.length == 1) {
      return <TransactionEntity>[await createTransaction(drafts.first)];
    }

    final now = DateTime.now();
    final ids = <String>[for (var i = 0; i < drafts.length; i++) _uuid.v4()];
    final splitMaps = <Map<String, dynamic>>[];

    await _db.transaction(() async {
      for (var i = 0; i < drafts.length; i++) {
        final draft = drafts[i];
        final id = ids[i];
        final companion = buildTransactionInsertCompanion(
          localId: id,
          draft: draft,
          now: now,
        ).copyWith(splitCount: Value(drafts.length));
        await _db.into(_db.transactions).insert(companion);

        final singlePayload = buildFireflyTransactionPayload(
          externalId: id,
          draft: draft,
        );
        final txList = singlePayload['transactions'] as List<dynamic>;
        splitMaps.add(txList.first as Map<String, dynamic>);
      }

      final firstDesc = FireflyTextUtils.clampDescription(drafts.first.description);
      final payloadJson = jsonEncode(<String, dynamic>{
        if (splitMaps.length > 1)
          'group_title': firstDesc.isNotEmpty ? firstDesc : 'Split transaction',
        'error_if_duplicate_hash': false,
        'apply_rules': true,
        'fire_webhooks': false,
        'transactions': splitMaps,
      });

      await _db.into(_db.syncQueue).insert(
            _newQueueRow(
              localId: ids.first,
              operation: SyncStates.pendingCreate,
              payloadJson: payloadJson,
              externalId: ids.first,
              now: now,
            ),
          );
      await _rememberLastUsed(drafts.first, now);
    });

    final rows = await (_db.select(_db.transactions)
          ..where((t) => t.localId.isIn(ids)))
        .get();
    final byId = <String, TransactionEntity>{
      for (final row in rows) row.localId: mapTransactionRowToEntity(row),
    };
    return <TransactionEntity>[
      for (final id in ids)
        if (byId[id] != null) byId[id]!,
    ];
  }

  Future<List<TransactionEntity>> getSplitGroupByRemoteId(
    String remoteId,
  ) async {
    final rows = await (_db.select(_db.transactions)
          ..where((t) =>
              t.remoteId.equals(remoteId) & t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
    return rows.map(mapTransactionRowToEntity).toList();
  }

  Future<List<TransactionEntity>> updateSplitWithdrawal({
    required String remoteId,
    required List<({String? localId, TransactionDraft draft})> lines,
  }) async {
    if (lines.isEmpty) {
      throw ArgumentError('Split update requires at least one line.');
    }
    final now = DateTime.now();
    final keptIds = <String>[];

    await _db.transaction(() async {
      final existingRows = await (_db.select(_db.transactions)
            ..where((t) => t.remoteId.equals(remoteId)))
          .get();
      final existingById = <String, Transaction>{
        for (final row in existingRows) row.localId: row,
      };
      final existingIds = existingById.keys.toSet();

      // Preserve original remote snapshots across repeated offline edits of the same group.
      final activeQueueRows = await (_db.select(_db.syncQueue)
            ..where((q) =>
                q.entityType.equals(SyncEntityTypes.transaction) &
                q.status.isNotValue(SyncQueueStatus.completed) &
                (q.remoteId.equals(remoteId) |
                    (existingIds.isEmpty
                        ? const Constant(false)
                        : q.entityLocalId.isIn(existingIds))))
            ..orderBy([(q) => OrderingTerm.desc(q.updatedAt)]))
          .get();

      final prevMap = <String, Map<String, dynamic>>{};
      final priorRemovedIds = <String>{};
      for (final q in activeQueueRows) {
        try {
          final decoded = jsonDecode(q.payloadJson);
          if (decoded is! Map<String, dynamic>) continue;
          final rawMap = decoded['_amberfly_prev_map'];
          if (rawMap is Map<String, dynamic>) {
            for (final entry in rawMap.entries) {
              if (entry.value is Map<String, dynamic> &&
                  !prevMap.containsKey(entry.key)) {
                prevMap[entry.key] =
                    Map<String, dynamic>.from(entry.value as Map);
              }
            }
          }
          final rawPrev = decoded['_amberfly_prev'];
          if (rawPrev is Map<String, dynamic> &&
              !prevMap.containsKey(q.entityLocalId)) {
            prevMap[q.entityLocalId] = Map<String, dynamic>.from(rawPrev);
          }
          final rawRemoved = decoded['_amberfly_removed_local_ids'];
          if (rawRemoved is List) {
            for (final id in rawRemoved) {
              if (id is String && id.isNotEmpty) priorRemovedIds.add(id);
            }
          }
        } catch (_) {
          // Ignore malformed legacy queue entries.
        }
      }

      final splitMaps = <Map<String, dynamic>>[];
      for (final line in lines) {
        final existingId = line.localId;
        final existing =
            existingId != null ? existingById[existingId] : null;

        if (existing != null) {
          keptIds.add(existing.localId);
          if (!prevMap.containsKey(existing.localId) &&
              existing.syncState != SyncStates.pendingCreate) {
            prevMap[existing.localId] = <String, dynamic>{
              'type': existing.type,
              'amount_minor': existing.amountMinor,
              'source_id': existing.sourceId,
              'destination_id': existing.destinationId,
            };
          }
          final preservedExternalId =
              (existing.externalId != null && existing.externalId!.isNotEmpty)
                  ? existing.externalId!
                  : existing.localId;
          final isNewOffline = existing.transactionJournalId == null ||
              existing.transactionJournalId!.isEmpty;
          await (_db.update(_db.transactions)
                ..where((t) => t.localId.equals(existing.localId)))
              .write(
            buildTransactionUpdateCompanion(
              preservedExternalId: preservedExternalId,
              draft: line.draft,
              nextSyncState: isNewOffline
                  ? SyncStates.pendingCreate
                  : SyncStates.pendingUpdate,
              now: now,
            ).copyWith(
              splitCount: Value(lines.length),
              isDeleted: const Value(false),
            ),
          );
          final single = buildFireflyTransactionPayload(
            externalId: preservedExternalId,
            transactionJournalId: existing.transactionJournalId,
            draft: line.draft,
          );
          splitMaps.add((single['transactions'] as List<dynamic>).first
              as Map<String, dynamic>);
        } else {
          final newId = _uuid.v4();
          keptIds.add(newId);
          await _db.into(_db.transactions).insert(
                buildTransactionInsertCompanion(
                  localId: newId,
                  draft: line.draft,
                  now: now,
                ).copyWith(
                  remoteId: Value(remoteId),
                  splitCount: Value(lines.length),
                ),
              );
          final single = buildFireflyTransactionPayload(
            externalId: newId,
            draft: line.draft,
          );
          splitMaps.add((single['transactions'] as List<dynamic>).first
              as Map<String, dynamic>);
        }
      }

      final keptSet = keptIds.toSet();
      final removedLocalIds = <String>{...priorRemovedIds}
        ..removeWhere(keptSet.contains);

      for (final row in existingRows) {
        if (keptSet.contains(row.localId)) continue;
        final hasJournal = row.transactionJournalId != null &&
            row.transactionJournalId!.isNotEmpty;
        if (hasJournal) {
          removedLocalIds.add(row.localId);
          await (_db.update(_db.transactions)
                ..where((t) => t.localId.equals(row.localId)))
              .write(
            TransactionsCompanion(
              isDeleted: const Value(true),
              syncState: const Value(SyncStates.pendingDelete),
              lastError: const Value(null),
              updatedAt: Value(now),
            ),
          );
        } else {
          removedLocalIds.add(row.localId);
          await (_db.delete(_db.transactions)
                ..where((t) => t.localId.equals(row.localId)))
              .go();
        }
      }

      if (activeQueueRows.isNotEmpty) {
        await (_db.delete(_db.syncQueue)
              ..where((q) =>
                  q.id.isIn(activeQueueRows.map((q) => q.id).toList())))
            .go();
      }

      final primaryId = keptIds.first;
      final primaryExisting = existingById[primaryId];
      final primaryExternalId =
          (primaryExisting?.externalId?.isNotEmpty == true)
              ? primaryExisting!.externalId!
              : primaryId;

      final firstDesc =
          FireflyTextUtils.clampDescription(lines.first.draft.description);
      final payloadJson = jsonEncode(<String, dynamic>{
        if (splitMaps.length > 1)
          'group_title': firstDesc.isNotEmpty ? firstDesc : 'Split transaction',
        'apply_rules': false,
        'fire_webhooks': false,
        'transactions': splitMaps,
        '_amberfly_split_edit': true,
        if (prevMap[primaryId] != null) '_amberfly_prev': prevMap[primaryId],
        if (prevMap.isNotEmpty) '_amberfly_prev_map': prevMap,
        '_amberfly_removed_local_ids': removedLocalIds.toList(),
      });

      await _db.into(_db.syncQueue).insert(
            _newQueueRow(
              localId: primaryId,
              operation: SyncStates.pendingUpdate,
              payloadJson: payloadJson,
              externalId: primaryExternalId,
              remoteId: remoteId,
              transactionJournalId: primaryExisting?.transactionJournalId,
              now: now,
            ),
          );
      await _rememberLastUsed(lines.first.draft, now);
    });

    final updatedRows = await (_db.select(_db.transactions)
          ..where((t) => t.localId.isIn(keptIds)))
        .get();
    final byId = <String, TransactionEntity>{
      for (final row in updatedRows) row.localId: mapTransactionRowToEntity(row),
    };
    return <TransactionEntity>[
      for (final id in keptIds)
        if (byId[id] != null) byId[id]!,
    ];
  }
}
