part of 'sync_mappers.dart';

TransactionsCompanion _mapHydratedSplitFields(Map<String, dynamic> split) {
  final hasTags = split.containsKey('tags');
  String? tagsJson;
  if (hasTags) {
    final rawTags = split['tags'];
    tagsJson = rawTags is List && rawTags.isNotEmpty
        ? jsonEncode(rawTags.map((e) => e.toString()).toList())
        : null;
  }

  return TransactionsCompanion(
    budgetId: split.containsKey('budget_id')
        ? Value(_asString(split['budget_id']))
        : const Value.absent(),
    budgetName: split.containsKey('budget_name')
        ? Value(_asString(split['budget_name']))
        : const Value.absent(),
    tagsJson: hasTags ? Value(tagsJson) : const Value.absent(),
    reconciled: split.containsKey('reconciled')
        ? Value(_asBool(split['reconciled']) ?? false)
        : const Value.absent(),
    categoryId: split.containsKey('category_id')
        ? Value(_asString(split['category_id']))
        : const Value.absent(),
    categoryName: split.containsKey('category_name')
        ? Value(_asString(split['category_name']))
        : const Value.absent(),
    description: split.containsKey('description')
        ? Value(_asString(split['description']) ?? '')
        : const Value.absent(),
    notes: split.containsKey('notes')
        ? Value(_asString(split['notes']))
        : const Value.absent(),
  );
}

({String remoteId, String? transactionJournalId, TransactionsCompanion hydratedFields})?
    _extractHydratedTransaction(
  Map<String, dynamic> responseJson, {
  String? preferredExternalId,
}) {
  final item = SyncMappers.extractDataObject(responseJson);
  if (item == null) return null;
  return _extractHydratedFromItem(item, preferredExternalId: preferredExternalId);
}

({String remoteId, String? transactionJournalId, TransactionsCompanion hydratedFields})?
    _extractHydratedFromItem(
  Map<String, dynamic> item, {
  String? preferredExternalId,
}) {
  final remoteId = _asString(item['id']);
  if (remoteId == null || remoteId.isEmpty) return null;

  final attrs = item['attributes'];
  if (attrs is! Map<String, dynamic>) {
    return (
      remoteId: remoteId,
      transactionJournalId: null,
      hydratedFields: const TransactionsCompanion(),
    );
  }
  final splits = attrs['transactions'];
  if (splits is! List || splits.isEmpty) {
    return (
      remoteId: remoteId,
      transactionJournalId: null,
      hydratedFields: const TransactionsCompanion(),
    );
  }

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
  if (chosen == null) {
    return (
      remoteId: remoteId,
      transactionJournalId: null,
      hydratedFields: const TransactionsCompanion(),
    );
  }

  return (
    remoteId: remoteId,
    transactionJournalId: _asString(chosen['transaction_journal_id']),
    hydratedFields: _mapHydratedSplitFields(chosen),
  );
}

({
  String remoteId,
  Map<String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})> byExternalId,
  String? primaryJournalId,
})? _extractHydratedSplitsByExternalId(Map<String, dynamic> itemOrResponse) {
  final item = itemOrResponse.containsKey('attributes')
      ? itemOrResponse
      : SyncMappers.extractDataObject(itemOrResponse);
  if (item == null) return null;
  final remoteId = _asString(item['id']);
  if (remoteId == null || remoteId.isEmpty) return null;
  final attrs = item['attributes'];
  if (attrs is! Map<String, dynamic>) return null;
  final splits = attrs['transactions'];
  if (splits is! List) return null;

  final result = <String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})>{};
  String? primaryJournalId;
  for (final raw in splits) {
    if (raw is! Map<String, dynamic>) continue;
    final jid = _asString(raw['transaction_journal_id']);
    primaryJournalId ??= jid;
    final ext = _asString(raw['external_id'])?.trim();
    if (ext == null || ext.isEmpty) continue;
    result[ext] = (
      transactionJournalId: jid,
      hydratedFields: _mapHydratedSplitFields(raw),
    );
  }
  if (result.isEmpty) return null;
  return (
    remoteId: remoteId,
    byExternalId: result,
    primaryJournalId: primaryJournalId,
  );
}

TransactionsCompanion? _mapRemoteTransaction(
  Map<String, dynamic> item, {
  required DateTime now,
  String? existingLocalId,
  DateTime? existingCreatedAt,
}) {
  return _mapRemoteTransactionSplits(
    item,
    now: now,
    existingLocalIdByJournal: existingLocalId != null
        ? <String, ({String localId, DateTime createdAt})>{
            '__first__': (
              localId: existingLocalId,
              createdAt: existingCreatedAt ?? now,
            ),
          }
        : const <String, ({String localId, DateTime createdAt})>{},
  ).firstOrNull;
}

List<TransactionsCompanion> _mapRemoteTransactionSplits(
  Map<String, dynamic> item, {
  required DateTime now,
  Map<String, ({String localId, DateTime createdAt})>
      existingLocalIdByJournal =
      const <String, ({String localId, DateTime createdAt})>{},
  Map<String, ({String localId, DateTime createdAt})>
      existingLocalIdByExternal =
      const <String, ({String localId, DateTime createdAt})>{},
}) {
  final remoteId = _asString(item['id']);
  final attrs = item['attributes'];
  if (remoteId == null || remoteId.isEmpty || attrs is! Map<String, dynamic>) {
    return const <TransactionsCompanion>[];
  }

  final splits = attrs['transactions'];
  if (splits is! List || splits.isEmpty) {
    return const <TransactionsCompanion>[];
  }

  final typedSplits = splits.whereType<Map<String, dynamic>>().toList();
  if (typedSplits.isEmpty) return const <TransactionsCompanion>[];

  final out = <TransactionsCompanion>[];
  for (var i = 0; i < typedSplits.length; i++) {
    final split = typedSplits[i];
    final journalId = _asString(split['transaction_journal_id']);
    final externalId = _asString(split['external_id']);
    final match = (externalId != null && externalId.isNotEmpty
            ? existingLocalIdByExternal[externalId]
            : null) ??
        (journalId != null && journalId.isNotEmpty
            ? existingLocalIdByJournal[journalId]
            : null) ??
        (i == 0 ? existingLocalIdByJournal['__first__'] : null);
    final localId = match?.localId ?? 'ff_${remoteId}_${journalId ?? '$i'}';
    final type = _asString(split['type']) ?? TransactionTypes.withdrawal;
    final date = _parseDate(split['date']) ?? now;

    final decimals = _asInt(split['currency_decimal_places']) ?? AppConstants.defaultDecimalPlaces;
    final pcDecimals = _asInt(split['primary_currency_decimal_places']) ?? decimals;
    final foreignDecimals = _asInt(split['foreign_currency_decimal_places']) ?? decimals;

    final amountMinor = _parseMinor(split['amount'], decimals) ?? 0;
    final pcAmountMinor = _parseMinor(split['pc_amount'], pcDecimals);
    final foreignAmountMinor = _parseMinor(split['foreign_amount'], foreignDecimals);

    final rawTags = split['tags'];
    final tagsJson = rawTags is List && rawTags.isNotEmpty
        ? jsonEncode(rawTags.map((e) => e.toString()).toList())
        : null;

    final createdAt = match?.createdAt ?? _parseDate(attrs['created_at']) ?? date;
    final updatedAt = _parseDate(attrs['updated_at']) ?? now;

    out.add(
      TransactionsCompanion(
        localId: Value(localId),
        externalId: Value(externalId),
        remoteId: Value(remoteId),
        transactionJournalId: Value(journalId),
        type: Value(type),
        date: Value(date),
        amountMinor: Value(amountMinor.abs()),
        pcAmountMinor: Value(pcAmountMinor?.abs()),
        foreignAmountMinor: Value(foreignAmountMinor?.abs()),
        currencyId: Value(_asString(split['currency_id'])),
        currencyCode: Value(_asString(split['currency_code']) ?? AppConstants.fallbackCurrencyCode),
        currencySymbol: Value(_asString(split['currency_symbol']) ?? AppConstants.fallbackCurrencySymbol),
        currencyDecimalPlaces: Value(decimals),
        foreignCurrencyCode: Value(_asString(split['foreign_currency_code'])),
        foreignCurrencySymbol: Value(_asString(split['foreign_currency_symbol'])),
        foreignCurrencyDecimalPlaces: Value(_asInt(split['foreign_currency_decimal_places'])),
        primaryCurrencyId: Value(_asString(split['primary_currency_id'])),
        primaryCurrencyCode: Value(_asString(split['primary_currency_code'])),
        primaryCurrencySymbol: Value(_asString(split['primary_currency_symbol'])),
        primaryCurrencyDecimalPlaces: Value(_asInt(split['primary_currency_decimal_places'])),
        sourceId: Value(_asString(split['source_id'])),
        sourceName: Value(_asString(split['source_name'])),
        sourceType: Value(_asString(split['source_type'])),
        destinationId: Value(_asString(split['destination_id'])),
        destinationName: Value(_asString(split['destination_name'])),
        destinationType: Value(_asString(split['destination_type'])),
        categoryId: Value(_asString(split['category_id'])),
        categoryName: Value(_asString(split['category_name'])),
        budgetId: Value(_asString(split['budget_id'])),
        budgetName: Value(_asString(split['budget_name'])),
        description: Value(_asString(split['description']) ?? ''),
        notes: Value(_asString(split['notes'])),
        tagsJson: Value(tagsJson),
        splitCount: Value(typedSplits.length),
        reconciled: Value(_asBool(split['reconciled']) ?? false),
        isDeleted: const Value(false),
        syncState: const Value(SyncStates.synced),
        lastError: const Value(null),
        createdAt: Value(createdAt),
        updatedAt: Value(updatedAt),
      ),
    );
  }
  return out;
}
