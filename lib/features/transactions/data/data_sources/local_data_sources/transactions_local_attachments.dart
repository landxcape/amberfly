part of 'transactions_local_data_source.dart';

mixin _TransactionsLocalAttachmentsMixin {
  AppDatabase get _db;
  Uuid get _uuid;

  Future<RecordExtras> getRecordExtras(String journalId) async {
    final linkRows = await (_db.select(_db.journalLinks)
          ..where(
            (l) => l.inwardId.equals(journalId) | l.outwardId.equals(journalId),
          ))
        .get();

    final otherIds = <String>{};
    for (final row in linkRows) {
      final other = row.inwardId == journalId ? row.outwardId : row.inwardId;
      otherIds.add(other);
    }

    final descriptionsByJournal = <String, String>{};
    if (otherIds.isNotEmpty) {
      final otherTxRows = await (_db.select(_db.transactions)
            ..where(
              (t) =>
                  t.isDeleted.equals(false) &
                  t.transactionJournalId.isIn(otherIds),
            ))
          .get();
      for (final tx in otherTxRows) {
        final jid = tx.transactionJournalId;
        if (jid != null && jid.isNotEmpty) {
          descriptionsByJournal[jid] = tx.description;
        }
      }
    }

    final links = linkRows.map((row) {
      final isInward = row.inwardId == journalId;
      final otherId = isInward ? row.outwardId : row.inwardId;
      final directionLabel = isInward
          ? (row.inwardLabel?.trim().isNotEmpty == true
              ? row.inwardLabel!.trim()
              : row.linkTypeName)
          : (row.outwardLabel?.trim().isNotEmpty == true
              ? row.outwardLabel!.trim()
              : row.linkTypeName);
      return JournalLinkDisplay(
        id: row.id,
        linkTypeName: row.linkTypeName,
        directionLabel: directionLabel,
        otherJournalId: otherId,
        otherDescription: descriptionsByJournal[otherId],
        notes: row.notes,
      );
    }).toList();

    final attRows = await (_db.select(_db.attachments)
          ..where(
            (a) =>
                a.attachableType.equals('TransactionJournal') &
                a.attachableId.equals(journalId) &
                a.syncState.isNotValue(SyncStates.pendingDelete),
          )
          ..orderBy([(a) => OrderingTerm.desc(a.createdAt)]))
        .get();

    final attachments = attRows.map(_mapAttachmentRow).toList();
    return RecordExtras(links: links, attachments: attachments);
  }

  Future<AttachmentItem> queueAttachmentUpload({
    required String journalId,
    required String sourceFilePath,
    required String filename,
    String? title,
  }) async {
    final now = DateTime.now().toUtc();
    final localId = _uuid.v4();
    final clampedFilename = FireflyTextUtils.clampFilename(filename);
    final rawTitle =
        title != null ? FireflyTextUtils.clampShortName(title) : '';
    final clampedTitle = rawTitle.isEmpty ? null : rawTitle;
    final docsDir = await getApplicationDocumentsDirectory();
    final targetDir = Directory(p.join(docsDir.path, 'attachments'));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }
    final safeName = FireflyTextUtils.clampFilename(
      clampedFilename.replaceAll(RegExp(r'[^\w.\-+]'), '_'),
      maxLength: 200,
    );
    final targetPath = p.join(targetDir.path, '${localId}_$safeName');
    final copied = await File(sourceFilePath).copy(targetPath);
    final size = await copied.length();
    if (size <= 0) {
      await copied.delete();
      throw const FormatException('Cannot attach an empty file.');
    }

    final payloadJson = jsonEncode(<String, dynamic>{
      'filename': clampedFilename,
      'attachable_type': 'TransactionJournal',
      'attachable_id': journalId,
      'title': ?clampedTitle,
    });

    await _db.transaction(() async {
      await _db.into(_db.attachments).insert(
            AttachmentsCompanion.insert(
              localId: localId,
              attachableType: const Value('TransactionJournal'),
              attachableId: journalId,
              filename: clampedFilename,
              title: Value(clampedTitle),
              size: Value(size),
              localPath: Value(targetPath),
              syncState: const Value(SyncStates.pendingCreate),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await _db.into(_db.syncQueue).insert(
            SyncQueueCompanion.insert(
              id: _uuid.v4(),
              entityType: SyncEntityTypes.attachment,
              entityLocalId: localId,
              operation: SyncStates.pendingCreate,
              payloadJson: payloadJson,
              status: const Value(SyncQueueStatus.pending),
              attempts: const Value(0),
              externalId: Value(localId),
              createdAt: now,
              updatedAt: now,
            ),
          );
    });

    final created = await getAttachmentByLocalId(localId);
    if (created == null) {
      throw StateError('Failed to load queued attachment $localId');
    }
    return created;
  }

  Future<AttachmentItem?> getAttachmentByLocalId(String localId) async {
    final row = await (_db.select(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .getSingleOrNull();
    return row == null ? null : _mapAttachmentRow(row);
  }

  Future<void> saveAttachmentLocalPath({
    required String localId,
    required String localPath,
  }) {
    return (_db.update(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .write(
      AttachmentsCompanion(
        localPath: Value(localPath),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> deleteAttachment(String localId) async {
    final now = DateTime.now().toUtc();
    final existing = await (_db.select(_db.attachments)
          ..where((a) => a.localId.equals(localId)))
        .getSingleOrNull();
    if (existing == null) return;

    final hasRemoteId =
        existing.remoteId != null && existing.remoteId!.trim().isNotEmpty;

    if (!hasRemoteId) {
      final path = existing.localPath;
      if (path != null && path.isNotEmpty) {
        final f = File(path);
        if (await f.exists()) {
          await f.delete();
        }
      }
      await _db.transaction(() async {
        await (_db.delete(_db.syncQueue)
              ..where((q) =>
                  q.entityType.equals(SyncEntityTypes.attachment) &
                  q.entityLocalId.equals(localId)))
            .go();
        await (_db.delete(_db.attachments)
              ..where((a) => a.localId.equals(localId)))
            .go();
      });
      return;
    }

    await _db.transaction(() async {
      await (_db.update(_db.attachments)
            ..where((a) => a.localId.equals(localId)))
          .write(
        AttachmentsCompanion(
          syncState: const Value(SyncStates.pendingDelete),
          lastError: const Value(null),
          updatedAt: Value(now),
        ),
      );
      await (_db.delete(_db.syncQueue)
            ..where((q) =>
                q.entityType.equals(SyncEntityTypes.attachment) &
                q.entityLocalId.equals(localId) &
                q.status.isNotValue(SyncQueueStatus.completed)))
          .go();
      await _db.into(_db.syncQueue).insert(
            SyncQueueCompanion.insert(
              id: _uuid.v4(),
              entityType: SyncEntityTypes.attachment,
              entityLocalId: localId,
              operation: SyncStates.pendingDelete,
              payloadJson: jsonEncode(<String, dynamic>{
                'filename': existing.filename,
                'remote_id': existing.remoteId,
              }),
              status: const Value(SyncQueueStatus.pending),
              attempts: const Value(0),
              remoteId: Value(existing.remoteId),
              createdAt: now,
              updatedAt: now,
            ),
          );
    });
  }

  static AttachmentItem _mapAttachmentRow(Attachment row) => AttachmentItem(
        localId: row.localId,
        remoteId: row.remoteId,
        attachableId: row.attachableId,
        filename: row.filename,
        title: row.title,
        mime: row.mime,
        size: row.size,
        localPath: row.localPath,
        syncState: row.syncState,
        lastError: row.lastError,
      );
}
