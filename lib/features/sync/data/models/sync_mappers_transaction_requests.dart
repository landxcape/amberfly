part of 'sync_mappers.dart';

RemoteTransactionIds? _findMatchingRemoteTransaction(
  Map<String, dynamic> searchJson,
  String externalId,
) {
  final target = externalId.trim();
  if (target.isEmpty) return null;

  for (final item in SyncMappers.extractDataList(searchJson)) {
    final remoteId = _asString(item['id']);
    if (remoteId == null || remoteId.isEmpty) continue;

    final attrs = item['attributes'];
    if (attrs is! Map<String, dynamic>) continue;
    final splits = attrs['transactions'];
    if (splits is! List) continue;

    for (final rawSplit in splits) {
      if (rawSplit is! Map<String, dynamic>) continue;
      final splitExternalId = _asString(rawSplit['external_id']);
      if (splitExternalId == target) {
        final journalId = _asString(rawSplit['transaction_journal_id']);
        return (remoteId: remoteId, transactionJournalId: journalId);
      }
    }
  }
  return null;
}

RemoteTransactionIds? _extractTransactionIds(
  Map<String, dynamic> responseJson, {
  String? preferredExternalId,
}) {
  final item = SyncMappers.extractDataObject(responseJson);
  if (item == null) return null;

  final remoteId = _asString(item['id']);
  if (remoteId == null || remoteId.isEmpty) return null;

  final attrs = item['attributes'];
  String? journalId;
  if (attrs is Map<String, dynamic>) {
    final splits = attrs['transactions'];
    if (splits is List && splits.isNotEmpty) {
      Map<String, dynamic>? chosen;
      if (preferredExternalId != null && preferredExternalId.isNotEmpty) {
        for (final raw in splits) {
          if (raw is Map<String, dynamic> && _asString(raw['external_id']) == preferredExternalId) {
            chosen = raw;
            break;
          }
        }
      }
      chosen ??= splits.whereType<Map<String, dynamic>>().firstOrNull;
      journalId = chosen != null ? _asString(chosen['transaction_journal_id']) : null;
    }
  }

  return (remoteId: remoteId, transactionJournalId: journalId);
}

RemoteTransactionIds? _extractRemoteIdsFromListItem(Map<String, dynamic> item) {
  final remoteId = _asString(item['id']);
  if (remoteId == null || remoteId.isEmpty) return null;

  final attrs = item['attributes'];
  String? journalId;
  if (attrs is Map<String, dynamic>) {
    final splits = attrs['transactions'];
    if (splits is List) {
      final first = splits.whereType<Map<String, dynamic>>().firstOrNull;
      journalId = first != null ? _asString(first['transaction_journal_id']) : null;
    }
  }
  return (remoteId: remoteId, transactionJournalId: journalId);
}

String? _extractFirstExternalIdFromListItem(Map<String, dynamic> item) {
  final attrs = item['attributes'];
  if (attrs is! Map<String, dynamic>) return null;
  final splits = attrs['transactions'];
  if (splits is! List) return null;
  final first = splits.whereType<Map<String, dynamic>>().firstOrNull;
  return first != null ? _asString(first['external_id']) : null;
}

Map<String, dynamic>? _findMatchingRemoteItem(
  Map<String, dynamic> searchJson,
  String externalId,
) {
  final target = externalId.trim();
  if (target.isEmpty) return null;

  for (final item in SyncMappers.extractDataList(searchJson)) {
    final remoteId = _asString(item['id']);
    if (remoteId == null || remoteId.isEmpty) continue;
    final attrs = item['attributes'];
    if (attrs is! Map<String, dynamic>) continue;
    final splits = attrs['transactions'];
    if (splits is! List) continue;
    for (final rawSplit in splits) {
      if (rawSplit is! Map<String, dynamic>) continue;
      if (_asString(rawSplit['external_id']) == target) {
        return item;
      }
    }
  }
  return null;
}

Map<String, RemoteTransactionIds> _extractAllTransactionIdsByExternalId(
  Map<String, dynamic> responseJson,
) {
  final item = SyncMappers.extractDataObject(responseJson);
  if (item == null) return const <String, RemoteTransactionIds>{};
  final remoteId = _asString(item['id']);
  if (remoteId == null || remoteId.isEmpty) return const <String, RemoteTransactionIds>{};
  final attrs = item['attributes'];
  if (attrs is! Map<String, dynamic>) return const <String, RemoteTransactionIds>{};
  final splits = attrs['transactions'];
  if (splits is! List) return const <String, RemoteTransactionIds>{};

  final result = <String, RemoteTransactionIds>{};
  for (final raw in splits) {
    if (raw is! Map<String, dynamic>) continue;
    final ext = _asString(raw['external_id'])?.trim();
    if (ext == null || ext.isEmpty) continue;
    result[ext] = (
      remoteId: remoteId,
      transactionJournalId: _asString(raw['transaction_journal_id']),
    );
  }
  return result;
}

Map<String, dynamic> _buildTransactionCreateBody({
  required Transaction tx,
  required String externalId,
}) {
  final split = _buildTransactionSplitMap(
    tx: tx,
    externalId: externalId,
  );
  return <String, dynamic>{
    'error_if_duplicate_hash': false,
    'apply_rules': tx.type != TransactionTypes.reconciliation,
    'fire_webhooks': false,
    'transactions': <Map<String, dynamic>>[split],
  };
}

Map<String, dynamic> _buildTransactionUpdateBody({
  required Transaction tx,
  required String transactionJournalId,
  required String externalId,
}) {
  final split = _buildTransactionSplitMap(
    tx: tx,
    externalId: externalId,
    transactionJournalId: transactionJournalId,
    includeNullableClearFields: true,
  );
  return <String, dynamic>{
    'apply_rules': false,
    'fire_webhooks': false,
    'transactions': <Map<String, dynamic>>[split],
  };
}

Map<String, dynamic> _buildSplitSafeTransactionUpdateBody({
  required Map<String, dynamic> existingGroupJson,
  required Transaction tx,
  required String transactionJournalId,
  required String externalId,
}) {
  final updatedSplit = _buildTransactionSplitMap(
    tx: tx,
    externalId: externalId,
    transactionJournalId: transactionJournalId,
    includeNullableClearFields: true,
  );
  final item = SyncMappers.extractDataObject(existingGroupJson);
  final attrs = item?['attributes'];
  final rawSplits = attrs is Map<String, dynamic> ? attrs['transactions'] : null;
  if (rawSplits is! List || rawSplits.length <= 1) {
    return <String, dynamic>{
      'apply_rules': false,
      'fire_webhooks': false,
      'transactions': <Map<String, dynamic>>[updatedSplit],
    };
  }

  final merged = <Map<String, dynamic>>[];
  var replaced = false;
  for (final raw in rawSplits) {
    if (raw is! Map<String, dynamic>) continue;
    final jid = _asString(raw['transaction_journal_id'])?.trim();
    final ext = _asString(raw['external_id'])?.trim();
    if (!replaced &&
        ((jid != null && jid == transactionJournalId) ||
            (ext != null && ext.isNotEmpty && ext == externalId))) {
      merged.add(updatedSplit);
      replaced = true;
    } else {
      merged.add(<String, dynamic>{
        if (jid != null && jid.isNotEmpty) 'transaction_journal_id': jid,
        'type': raw['type'],
        'date': raw['date'],
        'amount': raw['amount'],
        'description': raw['description'],
        if (raw['currency_code'] != null) 'currency_code': raw['currency_code'],
        if (raw['source_id'] != null) 'source_id': raw['source_id'],
        if (raw['destination_id'] != null) 'destination_id': raw['destination_id'],
        if (raw['category_name'] != null) 'category_name': raw['category_name'],
        if (raw['budget_id'] != null) 'budget_id': raw['budget_id'],
        if (raw['notes'] != null) 'notes': raw['notes'],
        if (raw['tags'] != null) 'tags': raw['tags'],
        if (raw['external_id'] != null) 'external_id': raw['external_id'],
        if (raw['reconciled'] != null) 'reconciled': raw['reconciled'],
      });
    }
  }
  if (!replaced) {
    throw const FormatException(
      'Matching split line not found in remote group; refusing to overwrite sibling splits.',
    );
  }
  return <String, dynamic>{
    'apply_rules': false,
    'fire_webhooks': false,
    'transactions': merged,
  };
}

Map<String, dynamic> _buildTransactionSplitMap({
  required Transaction tx,
  required String externalId,
  String? transactionJournalId,
  bool includeNullableClearFields = false,
}) {
  final isTransfer = tx.type == TransactionTypes.transfer;
  final isReconciliation = tx.type == TransactionTypes.reconciliation;
  final hasSource = (tx.sourceId?.trim().isNotEmpty ?? false) ||
      (tx.sourceName?.trim().isNotEmpty ?? false);
  final hasDest = (tx.destinationId?.trim().isNotEmpty ?? false) ||
      (tx.destinationName?.trim().isNotEmpty ?? false);
  if (isTransfer && (!hasSource || !hasDest)) {
    throw const FormatException(
      'Transfer requires explicit source and destination accounts.',
    );
  }

  final split = <String, dynamic>{
    if (transactionJournalId != null && transactionJournalId.isNotEmpty) 'transaction_journal_id': transactionJournalId,
    'type': tx.type,
    'date': _formatLocalIsoWithOffset(tx.date),
    'amount': MoneyUtils.toApiDecimalString(
      tx.amountMinor.abs(),
      decimalPlaces: tx.currencyDecimalPlaces,
    ),
    // Firefly III strips \r/\n from description while keeping newlines in notes.
    'description': FireflyTextUtils.sanitizeDescription(tx.description),
    'currency_code': tx.currencyCode,
    'external_id': externalId,
    'reconciled': tx.reconciled,
  };

  if (tx.sourceId != null && tx.sourceId!.trim().isNotEmpty) {
    split['source_id'] = tx.sourceId!.trim();
  } else if (tx.sourceName != null && tx.sourceName!.trim().isNotEmpty) {
    split['source_name'] = tx.sourceName!.trim();
  }

  if (tx.destinationId != null && tx.destinationId!.trim().isNotEmpty) {
    split['destination_id'] = tx.destinationId!.trim();
  } else if (tx.destinationName != null && tx.destinationName!.trim().isNotEmpty) {
    split['destination_name'] = tx.destinationName!.trim();
  }

  if (isReconciliation) {
    if (includeNullableClearFields) {
      split['category_name'] = null;
    }
  } else if (tx.categoryName != null && tx.categoryName!.trim().isNotEmpty) {
    split['category_name'] = tx.categoryName!.trim();
  } else if (includeNullableClearFields) {
    split['category_name'] = null;
  }

  // OpenAPI v6.7.8: TransactionSplitUpdate marks budget_name readOnly; always clear via budget_id: null.
  if (tx.budgetId != null && tx.budgetId!.trim().isNotEmpty) {
    split['budget_id'] = tx.budgetId!.trim();
  } else if (includeNullableClearFields) {
    split['budget_id'] = null;
  } else if (tx.budgetName != null && tx.budgetName!.trim().isNotEmpty) {
    split['budget_name'] = tx.budgetName!.trim();
  }

  if (tx.notes != null && tx.notes!.trim().isNotEmpty) {
    split['notes'] = tx.notes!.trim();
  } else if (includeNullableClearFields) {
    split['notes'] = null;
  }

  if (tx.foreignAmountMinor != null &&
      tx.foreignAmountMinor! > 0 &&
      tx.foreignCurrencyCode != null &&
      tx.foreignCurrencyCode!.trim().isNotEmpty) {
    final foreignDecimals =
        tx.foreignCurrencyDecimalPlaces ?? tx.currencyDecimalPlaces;
    split['foreign_amount'] = MoneyUtils.toApiDecimalString(
      tx.foreignAmountMinor!.abs(),
      decimalPlaces: foreignDecimals,
    );
    split['foreign_currency_code'] = tx.foreignCurrencyCode!.trim();
  } else if (includeNullableClearFields) {
    split['foreign_amount'] = null;
    split['foreign_currency_code'] = null;
  }

  if (isTransfer &&
      tx.piggyBankId != null &&
      tx.piggyBankId!.trim().isNotEmpty) {
    split['piggy_bank_id'] = tx.piggyBankId!.trim();
  } else if (isTransfer &&
      tx.piggyBankName != null &&
      tx.piggyBankName!.trim().isNotEmpty) {
    split['piggy_bank_name'] = tx.piggyBankName!.trim();
  } else if (includeNullableClearFields && isTransfer) {
    split['piggy_bank_id'] = null;
  }

  final tags = SyncMappers.decodeTags(tx.tagsJson);
  if (tags.isNotEmpty) {
    split['tags'] = tags;
  } else if (includeNullableClearFields) {
    split['tags'] = <String>[];
  }

  return split;
}

String _formatLocalIsoWithOffset(DateTime dt) {
  final local = dt.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final h = local.hour.toString().padLeft(2, '0');
  final min = local.minute.toString().padLeft(2, '0');
  final s = local.second.toString().padLeft(2, '0');
  final offset = local.timeZoneOffset;
  final sign = offset.isNegative ? '-' : '+';
  final absMinutes = offset.inMinutes.abs();
  final offH = (absMinutes ~/ 60).toString().padLeft(2, '0');
  final offM = (absMinutes % 60).toString().padLeft(2, '0');
  return '$y-$m-${d}T$h:$min:$s$sign$offH:$offM';
}
