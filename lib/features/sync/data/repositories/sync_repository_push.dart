part of 'sync_repository_impl.dart';

extension _SyncRepositoryPush on SyncRepositoryImpl {
  Future<String?> _pushItem(SyncQueueData item) async {
    if (item.entityType == SyncEntityTypes.transaction) {
      switch (item.operation) {
        case SyncStates.pendingCreate:
          return _pushTransactionCreate(item);
        case SyncStates.pendingUpdate:
          return _pushTransactionUpdate(item);
        case SyncStates.pendingDelete:
          await _pushTransactionDelete(item);
          return null;
        default:
          throw AppError.validation('Unsupported transaction sync operation: ${item.operation}');
      }
    }

    if (item.entityType == SyncEntityTypes.category) {
      switch (item.operation) {
        case SyncStates.pendingCreate:
          await _pushCategoryCreate(item);
          return null;
        case SyncStates.pendingUpdate:
          await _pushCategoryUpdate(item);
          return null;
        default:
          throw AppError.validation('Unsupported category sync operation: ${item.operation}');
      }
    }

    if (item.entityType == SyncEntityTypes.attachment) {
      switch (item.operation) {
        case SyncStates.pendingCreate:
          return _pushAttachmentCreate(item);
        case SyncStates.pendingDelete:
          await _pushAttachmentDelete(item);
          return null;
        default:
          throw AppError.validation('Unsupported attachment sync operation: ${item.operation}');
      }
    }

    throw AppError.validation(
      'Unsupported sync queue item: ${item.entityType}/${item.operation}',
    );
  }

  Future<String?> _pushTransactionCreate(SyncQueueData item) async {
    final decodedPayload = SyncMappers.decodePayload(item.payloadJson);
    final rawSplits = decodedPayload['transactions'];
    if (rawSplits is List && rawSplits.length > 1) {
      return _pushMultiSplitTransactionCreate(item, decodedPayload, rawSplits);
    }

    final tx = await _local.getTransactionByLocalId(item.entityLocalId);
    if (tx == null) {
      await _local.markQueueCompleted(item.id);
      return null;
    }

    final externalId = (item.externalId?.trim().isNotEmpty == true)
        ? item.externalId!.trim()
        : (tx.externalId?.trim().isNotEmpty == true ? tx.externalId!.trim() : tx.localId);

    // Dedupe lookup first so a retried create never creates a duplicate on Firefly III.
    final searchJson = await _remote.searchTransactionsByExternalId(externalId);
    final existingItem = SyncMappers.findMatchingRemoteItem(searchJson, externalId);
    if (existingItem != null) {
      final hydrated = SyncMappers.extractHydratedTransaction(
        <String, dynamic>{'data': existingItem},
        preferredExternalId: externalId,
      );
      if (hydrated != null) {
        await _local.completeTransactionSync(
          queueItemId: item.id,
          localId: tx.localId,
          remoteId: hydrated.remoteId,
          transactionJournalId: hydrated.transactionJournalId,
          hydratedFields: hydrated.hydratedFields,
        );
        return hydrated.remoteId;
      }
    }

    final body = SyncMappers.buildTransactionCreateBody(
      tx: tx,
      externalId: externalId,
    );
    final response = await _remote.createTransaction(body);
    final hydrated = SyncMappers.extractHydratedTransaction(
      response,
      preferredExternalId: externalId,
    );
    if (hydrated == null) {
      throw const AppError.server(
        statusCode: 500,
        message: 'Firefly III returned an empty transaction response.',
      );
    }

    await _local.completeTransactionSync(
      queueItemId: item.id,
      localId: tx.localId,
      remoteId: hydrated.remoteId,
      transactionJournalId: hydrated.transactionJournalId,
      hydratedFields: hydrated.hydratedFields,
    );
    return hydrated.remoteId;
  }

  Future<String?> _pushMultiSplitTransactionCreate(
    SyncQueueData item,
    Map<String, dynamic> decodedPayload,
    List<dynamic> rawSplits,
  ) async {
    final firstSplit = rawSplits.whereType<Map<String, dynamic>>().firstOrNull;
    final firstExternalId = (item.externalId?.trim().isNotEmpty == true)
        ? item.externalId!.trim()
        : firstSplit?['external_id']?.toString().trim();
    if (firstExternalId == null || firstExternalId.isEmpty) {
      throw const AppError.validation('Multi-split transaction payload is missing external_id.');
    }

    final searchJson = await _remote.searchTransactionsByExternalId(firstExternalId);
    final existingItem = SyncMappers.findMatchingRemoteItem(searchJson, firstExternalId);
    if (existingItem != null) {
      final extracted = SyncMappers.extractHydratedSplitsByExternalId(existingItem);
      if (extracted != null) {
        await _local.completeSplitTransactionSync(
          queueItemId: item.id,
          remoteId: extracted.remoteId,
          byExternalId: extracted.byExternalId,
          primaryJournalId: extracted.primaryJournalId,
        );
        return extracted.remoteId;
      }
    }

    final sanitizedSplits = <Map<String, dynamic>>[
      for (final raw in rawSplits)
        if (raw is Map<String, dynamic>) SyncMappers.sanitizeSplitPayloadMap(raw),
    ];
    final body = <String, dynamic>{
      if (sanitizedSplits.length > 1)
        'group_title': SyncMappers.resolveSplitGroupTitle(
          decodedPayload,
          sanitizedSplits,
        ),
      'error_if_duplicate_hash': false,
      'apply_rules': sanitizedSplits.every(
        (s) => s['type'] != TransactionTypes.reconciliation,
      ),
      'fire_webhooks': false,
      'transactions': sanitizedSplits,
    };
    final response = await _remote.createTransaction(body);
    final extracted = SyncMappers.extractHydratedSplitsByExternalId(response);
    if (extracted == null) {
      throw const AppError.server(
        statusCode: 500,
        message: 'Firefly III returned an empty multi-split transaction response.',
      );
    }

    await _local.completeSplitTransactionSync(
      queueItemId: item.id,
      remoteId: extracted.remoteId,
      byExternalId: extracted.byExternalId,
      primaryJournalId: extracted.primaryJournalId,
    );
    return extracted.remoteId;
  }

  Future<String?> _pushTransactionUpdate(SyncQueueData item) async {
    final decodedPayload = SyncMappers.decodePayload(item.payloadJson);
    final rawSplits = decodedPayload['transactions'];
    if (rawSplits is List &&
        decodedPayload.containsKey('_amberfly_split_edit')) {
      return _pushMultiSplitTransactionUpdate(item, decodedPayload, rawSplits);
    }

    final tx = await _local.getTransactionByLocalId(item.entityLocalId);
    if (tx == null) {
      await _local.markQueueCompleted(item.id);
      return null;
    }

    var remoteId = (item.remoteId?.trim().isNotEmpty == true) ? item.remoteId!.trim() : tx.remoteId?.trim();
    if (remoteId == null || remoteId.isEmpty) {
      return _pushTransactionCreate(item);
    }

    final externalId = (item.externalId?.trim().isNotEmpty == true)
        ? item.externalId!.trim()
        : (tx.externalId?.trim().isNotEmpty == true ? tx.externalId!.trim() : tx.localId);

    var journalId = (item.transactionJournalId?.trim().isNotEmpty == true)
        ? item.transactionJournalId!.trim()
        : tx.transactionJournalId?.trim();

    if (journalId == null || journalId.isEmpty) {
      final searchJson = await _remote.searchTransactionsByExternalId(externalId);
      final found = SyncMappers.findMatchingRemoteTransaction(searchJson, externalId);
      final foundJournalId = found?.transactionJournalId;
      if (found != null && foundJournalId != null && foundJournalId.isNotEmpty) {
        remoteId = found.remoteId;
        journalId = foundJournalId;
      }
    }

    if (journalId == null || journalId.isEmpty) {
      throw const AppError.validation(
        'Missing transaction_journal_id required to update transaction safely.',
      );
    }

    Map<String, dynamic> body;
    if (tx.splitCount > 1) {
      final existingGroup = await _remote.getTransactionById(remoteId);
      body = SyncMappers.buildSplitSafeTransactionUpdateBody(
        existingGroupJson: existingGroup,
        tx: tx,
        transactionJournalId: journalId,
        externalId: externalId,
      );
    } else {
      body = SyncMappers.buildTransactionUpdateBody(
        tx: tx,
        transactionJournalId: journalId,
        externalId: externalId,
      );
    }

    Map<String, dynamic> response;
    try {
      response = await _remote.updateTransaction(remoteId, body);
    } catch (e) {
      final err = _toAppError(e);
      if (err is NotFoundError) {
        final searchJson = await _remote.searchTransactionsByExternalId(externalId);
        final relocated = SyncMappers.findMatchingRemoteTransaction(searchJson, externalId);
        if (relocated != null && relocated.transactionJournalId != null && relocated.transactionJournalId!.isNotEmpty) {
          final relocatedBody = SyncMappers.buildTransactionUpdateBody(
            tx: tx,
            transactionJournalId: relocated.transactionJournalId!,
            externalId: externalId,
          );
          response = await _remote.updateTransaction(relocated.remoteId, relocatedBody);
          remoteId = relocated.remoteId;
          journalId = relocated.transactionJournalId;
        } else {
          throw const AppError.notFound('Remote transaction no longer exists (404).');
        }
      } else {
        rethrow;
      }
    }

    final ids = SyncMappers.extractTransactionIds(
      response,
      preferredExternalId: externalId,
    );
    final resolvedRemoteId = ids?.remoteId ?? remoteId;
    final resolvedJournalId = ids?.transactionJournalId ?? journalId;

    await _local.completeTransactionSync(
      queueItemId: item.id,
      localId: tx.localId,
      remoteId: resolvedRemoteId,
      transactionJournalId: resolvedJournalId,
    );
    return resolvedRemoteId;
  }

  Future<String?> _pushMultiSplitTransactionUpdate(
    SyncQueueData item,
    Map<String, dynamic> decodedPayload,
    List<dynamic> rawSplits,
  ) async {
    final remoteId = item.remoteId?.trim();
    if (remoteId == null || remoteId.isEmpty) {
      throw const AppError.validation(
        'Missing remoteId required for multi-split transaction update.',
      );
    }
    final sanitizedSplits = <Map<String, dynamic>>[
      for (final raw in rawSplits)
        if (raw is Map<String, dynamic>)
          SyncMappers.sanitizeSplitPayloadMap(
            raw,
            stripReconciledForbidden: true,
          ),
    ];
    if (sanitizedSplits.isEmpty) {
      throw const AppError.validation(
        'Multi-split transaction update requires at least one split line.',
      );
    }
    final body = <String, dynamic>{
      if (sanitizedSplits.length > 1)
        'group_title': SyncMappers.resolveSplitGroupTitle(
          decodedPayload,
          sanitizedSplits,
        ),
      'apply_rules': false,
      'fire_webhooks': false,
      'transactions': sanitizedSplits,
    };
    final response = await _remote.updateTransaction(remoteId, body);
    final extracted = SyncMappers.extractHydratedSplitsByExternalId(response);
    if (extracted == null) {
      throw const AppError.server(
        statusCode: 500,
        message: 'Firefly III returned an empty multi-split update response.',
      );
    }
    final rawRemoved = decodedPayload['_amberfly_removed_local_ids'];
    final removedLocalIds = <String>[
      if (rawRemoved is List)
        for (final id in rawRemoved)
          if (id is String && id.isNotEmpty) id,
    ];
    await _local.completeSplitTransactionUpdate(
      queueItemId: item.id,
      remoteId: extracted.remoteId,
      byExternalId: extracted.byExternalId,
      removedLocalIds: removedLocalIds,
      primaryJournalId: extracted.primaryJournalId,
    );
    return extracted.remoteId;
  }

  Future<String?> _pushAttachmentCreate(SyncQueueData item) async {
    final attachment = await _local.getAttachmentByLocalId(item.entityLocalId);
    if (attachment == null) {
      await _local.markQueueCompleted(item.id);
      return null;
    }

    final localPath = attachment.localPath;
    if (localPath == null || localPath.trim().isEmpty) {
      throw const AppError.validation('Attachment local file path is missing.');
    }
    final file = File(localPath);
    if (!await file.exists()) {
      throw const AppError.notFound('Local attachment file no longer exists.');
    }
    if (await file.length() <= 0) {
      throw const AppError.validation('Cannot upload an empty attachment file.');
    }

    var remoteId = (item.remoteId?.trim().isNotEmpty == true)
        ? item.remoteId!.trim()
        : attachment.remoteId?.trim();
    String? downloadUrl = attachment.downloadUrl;

    // Persist remoteId immediately after metadata POST so upload retries never duplicate it.
    if (remoteId == null || remoteId.isEmpty) {
      var attachableId = attachment.attachableId.trim();
      final numericId = RegExp(r'^\d+$');
      if (!numericId.hasMatch(attachableId)) {
        if (attachment.attachableType == 'TransactionJournal') {
          final linkedTx = await _local.getTransactionByLocalId(attachableId) ??
              await _local.findTransactionByRemoteOrExternal(
                externalId: attachableId,
              );
          final resolvedJournalId = linkedTx?.transactionJournalId?.trim();
          if (resolvedJournalId != null &&
              numericId.hasMatch(resolvedJournalId)) {
            attachableId = resolvedJournalId;
            await _local.updateAttachmentAttachableId(
              localId: attachment.localId,
              attachableId: attachableId,
            );
          }
        }
        if (!numericId.hasMatch(attachableId)) {
          throw const AppError.validation(
            'Attachment is waiting for its transaction to sync.',
          );
        }
      }

      final clampedTitle =
          FireflyTextUtils.clampShortName(attachment.title ?? '');
      final clampedNotes = FireflyTextUtils.clampNotes(attachment.notes ?? '');
      final body = <String, dynamic>{
        'filename': FireflyTextUtils.clampFilename(attachment.filename),
        'attachable_type': attachment.attachableType,
        'attachable_id': attachableId,
        if (clampedTitle.isNotEmpty) 'title': clampedTitle,
        if (clampedNotes.isNotEmpty) 'notes': clampedNotes,
      };
      final response = await _remote.createAttachment(body);
      final data = SyncMappers.extractDataObject(response);
      remoteId = data?['id']?.toString().trim();
      final attrs = data?['attributes'];
      if (attrs is Map<String, dynamic>) {
        downloadUrl = attrs['download_url']?.toString();
      }
      if (remoteId == null || remoteId.isEmpty) {
        throw const AppError.server(
          statusCode: 500,
          message: 'Firefly III returned an empty attachment response.',
        );
      }
      await _local.markAttachmentRemoteCreated(
        queueItemId: item.id,
        localId: attachment.localId,
        remoteId: remoteId,
        downloadUrl: downloadUrl,
      );
    }

    final bytes = await file.readAsBytes();
    await _remote.uploadAttachment(remoteId, bytes);
    await _local.completeAttachmentSync(
      queueItemId: item.id,
      localId: attachment.localId,
      remoteId: remoteId,
      downloadUrl: downloadUrl,
    );
    return remoteId;
  }

  Future<void> _pushAttachmentDelete(SyncQueueData item) async {
    final attachment = await _local.getAttachmentByLocalId(item.entityLocalId);
    final remoteId = (item.remoteId?.trim().isNotEmpty == true)
        ? item.remoteId!.trim()
        : attachment?.remoteId?.trim();

    if (remoteId != null && remoteId.isNotEmpty) {
      try {
        await _remote.deleteAttachment(remoteId);
      } catch (e) {
        final err = _toAppError(e);
        if (err is! NotFoundError) rethrow;
      }
    }

    final localPath = attachment?.localPath;
    if (localPath != null && localPath.isNotEmpty) {
      final f = File(localPath);
      if (await f.exists()) {
        await f.delete();
      }
    }
    if (attachment != null) {
      await _local.hardDeleteAttachment(attachment.localId);
    }
    await _local.markQueueCompleted(item.id, remoteId: remoteId);
  }

  Future<void> _pushTransactionDelete(SyncQueueData item) async {
    final tx = await _local.getTransactionByLocalId(item.entityLocalId);
    final remoteId = (item.remoteId?.trim().isNotEmpty == true) ? item.remoteId!.trim() : tx?.remoteId?.trim();

    if (remoteId != null && remoteId.isNotEmpty) {
      try {
        await _remote.deleteTransaction(remoteId);
      } catch (e) {
        final err = _toAppError(e);
        if (err is! NotFoundError) {
          rethrow;
        }
      }
    }

    if (tx != null) {
      await _local.hardDeleteTransaction(tx.localId);
    }
    await _local.markQueueCompleted(item.id, remoteId: remoteId);
  }

  Future<void> _pushCategoryCreate(SyncQueueData item) async {
    final body = SyncMappers.buildCategoryCreateBody(item.payloadJson);
    final name = body['name'];
    if (name is! String || name.trim().isEmpty) {
      throw const AppError.validation('Category name is required.');
    }

    final syncedAt = DateTime.now().toUtc();
    final existingRemote = await _findRemoteCategoryByName(
      name.trim().toLowerCase(),
      syncedAt,
    );
    if (existingRemote != null) {
      await _local.completeCategorySync(
        queueItemId: item.id,
        tempLocalId: item.entityLocalId,
        remoteRow: existingRemote,
      );
      return;
    }

    final response = await _remote.createCategory(body);
    final data = SyncMappers.extractDataObject(response);
    final remoteRow = data != null ? SyncMappers.mapCategory(data, syncedAt) : null;
    if (remoteRow == null) {
      throw const AppError.server(
        statusCode: 500,
        message: 'Firefly III returned an empty category response.',
      );
    }

    await _local.completeCategorySync(
      queueItemId: item.id,
      tempLocalId: item.entityLocalId,
      remoteRow: remoteRow,
    );
  }

  Future<void> _pushCategoryUpdate(SyncQueueData item) async {
    final remoteId = (item.remoteId?.trim().isNotEmpty == true)
        ? item.remoteId!.trim()
        : item.entityLocalId.trim();
    if (remoteId.isEmpty) {
      throw const AppError.validation('Category ID is required for update.');
    }
    final body = SyncMappers.buildCategoryUpdateBody(item.payloadJson);
    final name = body['name'];
    if (name is! String || name.trim().isEmpty) {
      throw const AppError.validation('Category name is required.');
    }

    final response = await _remote.updateCategory(remoteId, body);
    final data = SyncMappers.extractDataObject(response);
    final remoteRow = data != null
        ? SyncMappers.mapCategory(data, DateTime.now().toUtc())
        : null;
    if (remoteRow == null) {
      throw const AppError.server(
        statusCode: 500,
        message: 'Firefly III returned an empty category response.',
      );
    }

    await _local.completeCategorySync(
      queueItemId: item.id,
      tempLocalId: item.entityLocalId,
      remoteRow: remoteRow,
    );
  }

  Future<CategoriesCompanion?> _findRemoteCategoryByName(
    String normalizedName,
    DateTime syncedAt,
  ) async {
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};

    while (page <= totalPages) {
      final json = await _remote.getCategories(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      var hasNewId = false;
      for (final item in items) {
        final mapped = SyncMappers.mapCategory(item, syncedAt);
        if (mapped == null) continue;
        if (seenIds.add(mapped.id.value)) {
          hasNewId = true;
        }
        if (mapped.name.value.trim().toLowerCase() == normalizedName) {
          return mapped;
        }
      }

      if (!hasNewId) break;
      page++;
    }

    return null;
  }
}
