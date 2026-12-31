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

const Set<String> _reconciledForbiddenKeys = <String>{
  'amount',
  'currency_code',
  'currency_id',
  'foreign_amount',
  'foreign_currency_code',
  'foreign_currency_id',
  'source_id',
  'source_name',
  'destination_id',
  'destination_name',
};

String _resolveSplitGroupTitle(
  Map<String, dynamic> container,
  List<Map<String, dynamic>> splits,
) {
  final existing = FireflyTextUtils.clampDescription(
    _asString(container['group_title']) ?? '',
  );
  if (existing.isNotEmpty) return existing;
  final firstDesc = splits.isNotEmpty
      ? FireflyTextUtils.clampDescription(
          _asString(splits.first['description']) ?? '',
        )
      : '';
  return firstDesc.isNotEmpty ? firstDesc : 'Split transaction';
}

Map<String, dynamic> _sanitizeSplitPayloadMap(
  Map<String, dynamic> raw, {
  bool stripReconciledForbidden = false,
}) {
  final out = Map<String, dynamic>.from(raw);
  final isReconciliation = out['type'] == TransactionTypes.reconciliation;
  final isReconciled = _asBool(out['reconciled']) == true;

  void clampKey(String key, String Function(String) clamp) {
    final val = out[key];
    if (val is String) {
      final clamped = clamp(val);
      if (clamped.isEmpty) {
        out.remove(key);
      } else {
        out[key] = clamped;
      }
    }
  }

  if (out['description'] is String) {
    out['description'] =
        FireflyTextUtils.clampDescription(out['description'] as String);
  }
  clampKey('notes', FireflyTextUtils.clampNotes);
  clampKey('source_name', FireflyTextUtils.clampShortName);
  clampKey('destination_name', FireflyTextUtils.clampShortName);
  clampKey('category_name', FireflyTextUtils.clampShortName);
  clampKey('budget_name', FireflyTextUtils.clampShortName);
  clampKey('piggy_bank_name', FireflyTextUtils.clampShortName);
  clampKey('external_id', FireflyTextUtils.clampShortName);

  final rawTags = out['tags'];
  if (rawTags is List) {
    out['tags'] = FireflyTextUtils.clampTags(rawTags.map((e) => e.toString()));
  }

  if (isReconciliation) {
    final sourceId = _asString(out['source_id'])?.trim() ?? '';
    if (sourceId.isEmpty ||
        out['source_type'] == TransactionTypes.reconciliation) {
      out.remove('source_name');
    }
    final destId = _asString(out['destination_id'])?.trim() ?? '';
    if (destId.isEmpty ||
        out['destination_type'] == TransactionTypes.reconciliation) {
      out.remove('destination_name');
    }
  }

  if (stripReconciledForbidden && isReconciled) {
    out.removeWhere((key, _) => _reconciledForbiddenKeys.contains(key));
  }

  return out;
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
    omitReconciledForbiddenFields: tx.reconciled,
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
    omitReconciledForbiddenFields: tx.reconciled,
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
      final isSiblingReconciled = _asBool(raw['reconciled']) == true;
      final isSiblingReconciliation =
          raw['type'] == TransactionTypes.reconciliation;
      final siblingSourceId = _asString(raw['source_id'])?.trim();
      final siblingDestId = _asString(raw['destination_id'])?.trim();
      final siblingDesc = FireflyTextUtils.clampDescription(
        _asString(raw['description']) ?? '',
      );
      final siblingNotes = raw['notes'] is String
          ? FireflyTextUtils.clampNotes(raw['notes'] as String)
          : null;
      final siblingCatName = raw['category_name'] is String
          ? FireflyTextUtils.clampShortName(raw['category_name'] as String)
          : null;
      final siblingPiggyName = raw['piggy_bank_name'] is String
          ? FireflyTextUtils.clampShortName(raw['piggy_bank_name'] as String)
          : null;
      final siblingSourceName = raw['source_name'] is String
          ? FireflyTextUtils.clampShortName(raw['source_name'] as String)
          : null;
      final siblingDestName = raw['destination_name'] is String
          ? FireflyTextUtils.clampShortName(raw['destination_name'] as String)
          : null;
      final siblingExtId = raw['external_id'] is String
          ? FireflyTextUtils.clampShortName(raw['external_id'] as String)
          : null;
      final siblingTags = raw['tags'] is List
          ? FireflyTextUtils.clampTags(
              (raw['tags'] as List).map((e) => e.toString()),
            )
          : null;

      merged.add(<String, dynamic>{
        if (jid != null && jid.isNotEmpty) 'transaction_journal_id': jid,
        'type': raw['type'],
        'date': raw['date'],
        'description': siblingDesc,
        if (!isSiblingReconciled) ...<String, dynamic>{
          if (raw['amount'] != null) 'amount': raw['amount'],
          if (raw['currency_code'] != null)
            'currency_code': raw['currency_code'],
          if (raw['currency_id'] != null) 'currency_id': raw['currency_id'],
          if (raw['foreign_amount'] != null)
            'foreign_amount': raw['foreign_amount'],
          if (raw['foreign_currency_code'] != null)
            'foreign_currency_code': raw['foreign_currency_code'],
          if (raw['foreign_currency_id'] != null)
            'foreign_currency_id': raw['foreign_currency_id'],
          if (siblingSourceId != null && siblingSourceId.isNotEmpty)
            'source_id': siblingSourceId
          else if (!isSiblingReconciliation &&
              siblingSourceName != null &&
              siblingSourceName.isNotEmpty)
            'source_name': siblingSourceName,
          if (siblingDestId != null && siblingDestId.isNotEmpty)
            'destination_id': siblingDestId
          else if (!isSiblingReconciliation &&
              siblingDestName != null &&
              siblingDestName.isNotEmpty)
            'destination_name': siblingDestName,
        },
        if (raw['category_id'] != null) 'category_id': raw['category_id'],
        if (siblingCatName != null && siblingCatName.isNotEmpty)
          'category_name': siblingCatName,
        if (raw['budget_id'] != null) 'budget_id': raw['budget_id'],
        if (raw['bill_id'] != null) 'bill_id': raw['bill_id'],
        if (raw['order'] != null) 'order': raw['order'],
        if (raw['piggy_bank_id'] != null) 'piggy_bank_id': raw['piggy_bank_id'],
        if (siblingPiggyName != null && siblingPiggyName.isNotEmpty)
          'piggy_bank_name': siblingPiggyName,
        if (siblingNotes != null && siblingNotes.isNotEmpty)
          'notes': siblingNotes,
        if (siblingTags != null && siblingTags.isNotEmpty) 'tags': siblingTags,
        if (siblingExtId != null && siblingExtId.isNotEmpty)
          'external_id': siblingExtId,
        if (raw['reconciled'] != null) 'reconciled': raw['reconciled'],
      });
    }
  }
  if (!replaced) {
    throw const FormatException(
      'Matching split line not found in remote group; refusing to overwrite sibling splits.',
    );
  }
  final groupTitle = _resolveSplitGroupTitle(
    attrs is Map<String, dynamic> ? attrs : const <String, dynamic>{},
    <Map<String, dynamic>>[
      <String, dynamic>{'description': tx.description},
    ],
  );
  return <String, dynamic>{
    if (merged.length > 1) 'group_title': groupTitle,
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
  bool omitReconciledForbiddenFields = false,
}) {
  final isTransfer = tx.type == TransactionTypes.transfer;
  final isReconciliation = tx.type == TransactionTypes.reconciliation;
  final hasSource = (tx.sourceId?.trim().isNotEmpty ?? false) ||
      (tx.sourceName?.trim().isNotEmpty ?? false);
  final hasDest = (tx.destinationId?.trim().isNotEmpty ?? false) ||
      (tx.destinationName?.trim().isNotEmpty ?? false);
  if (isTransfer && !omitReconciledForbiddenFields && (!hasSource || !hasDest)) {
    throw const FormatException(
      'Transfer requires explicit source and destination accounts.',
    );
  }

  final clampedExternalId = FireflyTextUtils.clampShortName(externalId);
  final split = <String, dynamic>{
    if (transactionJournalId != null && transactionJournalId.isNotEmpty)
      'transaction_journal_id': transactionJournalId,
    'type': tx.type,
    'date': _formatLocalIsoWithOffset(tx.date),
    if (!omitReconciledForbiddenFields) ...<String, dynamic>{
      'amount': MoneyUtils.toApiDecimalString(
        tx.amountMinor.abs(),
        decimalPlaces: tx.currencyDecimalPlaces,
      ),
      'currency_code': tx.currencyCode,
    },
    // Firefly III strips \r/\n from description while keeping newlines in notes.
    'description': FireflyTextUtils.clampDescription(tx.description),
    if (clampedExternalId.isNotEmpty) 'external_id': clampedExternalId,
    'reconciled': tx.reconciled,
  };

  if (!omitReconciledForbiddenFields) {
    final sourceId = tx.sourceId?.trim() ?? '';
    final sourceName = FireflyTextUtils.clampShortName(tx.sourceName ?? '');
    if (sourceId.isNotEmpty) {
      split['source_id'] = sourceId;
    } else if (!isReconciliation && sourceName.isNotEmpty) {
      // Omit reconciliation counterparty name so Firefly auto-resolves it without 422.
      split['source_name'] = sourceName;
    }

    final destId = tx.destinationId?.trim() ?? '';
    final destName = FireflyTextUtils.clampShortName(tx.destinationName ?? '');
    if (destId.isNotEmpty) {
      split['destination_id'] = destId;
    } else if (!isReconciliation && destName.isNotEmpty) {
      split['destination_name'] = destName;
    }
  }

  final categoryName = FireflyTextUtils.clampShortName(tx.categoryName ?? '');
  if (isReconciliation) {
    if (includeNullableClearFields) {
      split['category_name'] = null;
    }
  } else if (categoryName.isNotEmpty) {
    split['category_name'] = categoryName;
  } else if (includeNullableClearFields) {
    split['category_name'] = null;
  }

  // OpenAPI v6.7.8: TransactionSplitUpdate marks budget_name readOnly; always clear via budget_id: null.
  final budgetName = FireflyTextUtils.clampShortName(tx.budgetName ?? '');
  if (tx.budgetId != null && tx.budgetId!.trim().isNotEmpty) {
    split['budget_id'] = tx.budgetId!.trim();
  } else if (includeNullableClearFields) {
    split['budget_id'] = null;
  } else if (budgetName.isNotEmpty) {
    split['budget_name'] = budgetName;
  }

  final notes = FireflyTextUtils.clampNotes(tx.notes ?? '');
  if (notes.isNotEmpty) {
    split['notes'] = notes;
  } else if (includeNullableClearFields) {
    split['notes'] = null;
  }

  if (!omitReconciledForbiddenFields) {
    final foreignCode = tx.foreignCurrencyCode?.trim() ?? '';
    if (tx.foreignAmountMinor != null &&
        tx.foreignAmountMinor! > 0 &&
        foreignCode.isNotEmpty) {
      final foreignDecimals =
          tx.foreignCurrencyDecimalPlaces ?? tx.currencyDecimalPlaces;
      split['foreign_amount'] = MoneyUtils.toApiDecimalString(
        tx.foreignAmountMinor!.abs(),
        decimalPlaces: foreignDecimals,
      );
      split['foreign_currency_code'] = foreignCode;
    } else if (includeNullableClearFields) {
      split['foreign_amount'] = null;
      split['foreign_currency_code'] = null;
    }
  }

  final piggyName = FireflyTextUtils.clampShortName(tx.piggyBankName ?? '');
  if (isTransfer &&
      tx.piggyBankId != null &&
      tx.piggyBankId!.trim().isNotEmpty) {
    split['piggy_bank_id'] = tx.piggyBankId!.trim();
  } else if (isTransfer && piggyName.isNotEmpty) {
    split['piggy_bank_name'] = piggyName;
  } else if (includeNullableClearFields && isTransfer) {
    split['piggy_bank_id'] = null;
  }

  final tags = FireflyTextUtils.clampTags(SyncMappers.decodeTags(tx.tagsJson));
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
