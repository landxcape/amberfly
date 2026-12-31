part of 'sync_mappers.dart';

Map<String, dynamic> _buildCategoryCreateBody(String payloadJson) {
  final decoded = SyncMappers.decodePayload(payloadJson);
  final name = FireflyTextUtils.clampCategoryName(_asString(decoded['name']) ?? '');
  final rawNotes = _asString(decoded['notes']);
  final notes = rawNotes != null ? FireflyTextUtils.clampCategoryNotes(rawNotes) : '';
  final color = FireflyTextUtils.normalizeCategoryColor(_asString(decoded['color']));

  return <String, dynamic>{
    'name': name,
    if (notes.isNotEmpty) 'notes': notes,
    'color': ?color,
  };
}

Map<String, dynamic> _buildCategoryUpdateBody(String payloadJson) {
  final decoded = SyncMappers.decodePayload(payloadJson);
  final name = FireflyTextUtils.clampCategoryName(_asString(decoded['name']) ?? '');
  final rawNotes = _asString(decoded['notes']);
  final notes = rawNotes != null ? FireflyTextUtils.clampCategoryNotes(rawNotes) : '';
  final color = FireflyTextUtils.normalizeCategoryColor(_asString(decoded['color']));

  return <String, dynamic>{
    'name': name,
    'color': color,
    'notes': notes.isNotEmpty ? notes : null,
  };
}

CurrenciesCompanion? _mapCurrency(Map<String, dynamic> item) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final code = _asString(attrs['code']);
  final name = _asString(attrs['name']);
  final symbol = _asString(attrs['symbol']);
  if (code == null || name == null || symbol == null) return null;

  return CurrenciesCompanion(
    id: Value(id),
    code: Value(code),
    name: Value(name),
    symbol: Value(symbol),
    decimalPlaces: Value(_asInt(attrs['decimal_places']) ?? AppConstants.defaultDecimalPlaces),
    enabled: Value(_asBool(attrs['enabled']) ?? true),
    isPrimary: Value(_asBool(attrs['primary']) ?? false),
    updatedAt: Value(_asString(attrs['updated_at'])),
  );
}

AccountsCompanion? _mapAccount(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final name = _asString(attrs['name']);
  final type = _asString(attrs['type']);
  if (name == null || type == null) return null;

  final decimals = _asInt(attrs['currency_decimal_places']) ?? AppConstants.defaultDecimalPlaces;
  final pcDecimals = _asInt(attrs['primary_currency_decimal_places']) ?? decimals;

  return AccountsCompanion(
    id: Value(id),
    name: Value(name),
    type: Value(type),
    accountRole: Value(_asString(attrs['account_role'])),
    active: Value(_asBool(attrs['active']) ?? true),
    includeNetWorth: Value(_asBool(attrs['include_net_worth']) ?? true),
    objectHasCurrencySetting: Value(_asBool(attrs['object_has_currency_setting']) ?? true),
    currencyId: Value(_asString(attrs['currency_id'])),
    currencyCode: Value(_asString(attrs['currency_code']) ?? AppConstants.fallbackCurrencyCode),
    currencyName: Value(_asString(attrs['currency_name']) ?? ''),
    currencySymbol: Value(_asString(attrs['currency_symbol']) ?? AppConstants.fallbackCurrencySymbol),
    currencyDecimalPlaces: Value(decimals),
    primaryCurrencyId: Value(_asString(attrs['primary_currency_id'])),
    primaryCurrencyCode: Value(_asString(attrs['primary_currency_code'])),
    primaryCurrencySymbol: Value(_asString(attrs['primary_currency_symbol'])),
    primaryCurrencyDecimalPlaces: Value(_asInt(attrs['primary_currency_decimal_places'])),
    currentBalanceMinor: Value(_parseMinor(attrs['current_balance'], decimals) ?? 0),
    pcCurrentBalanceMinor: Value(_parseMinor(attrs['pc_current_balance'], pcDecimals)),
    openingBalanceMinor: Value(_parseMinor(attrs['opening_balance'], decimals) ?? 0),
    virtualBalanceMinor: Value(_parseMinor(attrs['virtual_balance'], decimals) ?? 0),
    creditCardType: Value(_asString(attrs['credit_card_type'])),
    liabilityType: Value(_asString(attrs['liability_type'])),
    liabilityDirection: Value(_asString(attrs['liability_direction'])),
    notes: Value(_asString(attrs['notes'])),
    lastActivity: Value(_asString(attrs['last_activity'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

CategoriesCompanion? _mapCategory(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final name = _asString(attrs['name']);
  if (name == null || name.isEmpty) return null;

  return CategoriesCompanion(
    id: Value(id),
    name: Value(name),
    color: Value(_asString(attrs['color'])),
    notes: Value(_asString(attrs['notes'])),
    objectHasCurrencySetting: Value(_asBool(attrs['object_has_currency_setting']) ?? false),
    primaryCurrencyCode: Value(_asString(attrs['primary_currency_code'])),
    primaryCurrencySymbol: Value(_asString(attrs['primary_currency_symbol'])),
    primaryCurrencyDecimalPlaces: Value(_asInt(attrs['primary_currency_decimal_places'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

BudgetsCompanion? _mapBudget(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final name = _asString(attrs['name']);
  if (name == null || name.isEmpty) return null;

  return BudgetsCompanion(
    id: Value(id),
    name: Value(name),
    active: Value(_asBool(attrs['active']) ?? true),
    order: Value(_asInt(attrs['order']) ?? 0),
    notes: Value(_asString(attrs['notes'])),
    autoBudgetType: Value(_asString(attrs['auto_budget_type'])),
    autoBudgetPeriod: Value(_asString(attrs['auto_budget_period'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

BudgetLimitsCompanion? _mapBudgetLimit(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final budgetId = _asString(attrs['budget_id']);
  final start = _parseUtcDateOnly(attrs['start']);
  final end = _parseUtcDateOnly(attrs['end']);
  if (budgetId == null || budgetId.isEmpty || start == null || end == null) return null;

  final decimals = _asInt(attrs['currency_decimal_places']) ?? AppConstants.defaultDecimalPlaces;
  final pcDecimals = _asInt(attrs['primary_currency_decimal_places']) ?? decimals;

  return BudgetLimitsCompanion(
    id: Value(id),
    budgetId: Value(budgetId),
    start: Value(start),
    end: Value(end),
    currencyCode: Value(_asString(attrs['currency_code']) ?? AppConstants.fallbackCurrencyCode),
    currencySymbol: Value(_asString(attrs['currency_symbol']) ?? AppConstants.fallbackCurrencySymbol),
    currencyDecimalPlaces: Value(decimals),
    amountMinor: Value((_parseMinor(attrs['amount'], decimals) ?? 0).abs()),
    pcAmountMinor: Value(_parseMinor(attrs['pc_amount'], pcDecimals)?.abs()),
    primaryCurrencyCode: Value(_asString(attrs['primary_currency_code'])),
    primaryCurrencySymbol: Value(_asString(attrs['primary_currency_symbol'])),
    primaryCurrencyDecimalPlaces: Value(_asInt(attrs['primary_currency_decimal_places'])),
    period: Value(_asString(attrs['period'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

BillsCompanion? _mapBill(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final name = _asString(attrs['name']);
  if (name == null || name.isEmpty) return null;

  final decimals = _asInt(attrs['currency_decimal_places']) ?? AppConstants.defaultDecimalPlaces;
  final paidDates = <String>[];
  final rawPaid = attrs['paid_dates'];
  if (rawPaid is List) {
    for (final entry in rawPaid) {
      if (entry is Map && entry['date'] != null) {
        final parsed = _parseUtcDateOnly(entry['date']);
        if (parsed != null) paidDates.add(parsed.toIso8601String());
      }
    }
  }
  final payDates = <String>[];
  final rawPay = attrs['pay_dates'];
  if (rawPay is List) {
    for (final entry in rawPay) {
      final parsed = _parseUtcDateOnly(entry);
      if (parsed != null) payDates.add(parsed.toIso8601String());
    }
  }

  return BillsCompanion(
    id: Value(id),
    name: Value(name),
    active: Value(_asBool(attrs['active']) ?? true),
    currencyCode: Value(_asString(attrs['currency_code']) ?? AppConstants.fallbackCurrencyCode),
    currencySymbol: Value(_asString(attrs['currency_symbol']) ?? AppConstants.fallbackCurrencySymbol),
    currencyDecimalPlaces: Value(decimals),
    amountMinMinor: Value((_parseMinor(attrs['amount_min'], decimals) ?? 0).abs()),
    amountMaxMinor: Value((_parseMinor(attrs['amount_max'], decimals) ?? 0).abs()),
    amountAvgMinor: Value((_parseMinor(attrs['amount_avg'], decimals) ?? 0).abs()),
    repeatFreq: Value(_asString(attrs['repeat_freq']) ?? 'monthly'),
    nextExpectedMatch: Value(_parseUtcDateOnly(attrs['next_expected_match'])),
    paidDatesJson: Value(paidDates.isEmpty ? null : jsonEncode(paidDates)),
    payDatesJson: Value(payDates.isEmpty ? null : jsonEncode(payDates)),
    order: Value(_asInt(attrs['order']) ?? 0),
    notes: Value(_asString(attrs['notes'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

PiggyBanksCompanion? _mapPiggyBank(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final name = _asString(attrs['name']);
  if (name == null || name.isEmpty) return null;

  final decimals = _asInt(attrs['currency_decimal_places']) ?? AppConstants.defaultDecimalPlaces;
  final rawAccounts = attrs['accounts'];
  final firstAccount = rawAccounts is List
      ? rawAccounts.whereType<Map<String, dynamic>>().firstOrNull
      : null;
  final accountId = _asString(firstAccount?['account_id']) ?? _asString(attrs['account_id']);
  final accountName = _asString(firstAccount?['name']) ?? _asString(attrs['account_name']);

  return PiggyBanksCompanion(
    id: Value(id),
    name: Value(name),
    accountId: Value(accountId),
    accountName: Value(accountName),
    currencyCode: Value(_asString(attrs['currency_code']) ?? AppConstants.fallbackCurrencyCode),
    currencySymbol: Value(_asString(attrs['currency_symbol']) ?? AppConstants.fallbackCurrencySymbol),
    currencyDecimalPlaces: Value(decimals),
    targetAmountMinor: Value((_parseMinor(attrs['target_amount'], decimals) ?? 0).abs()),
    currentAmountMinor: Value((_parseMinor(attrs['current_amount'], decimals) ?? 0).abs()),
    leftToSaveMinor: Value((_parseMinor(attrs['left_to_save'], decimals) ?? 0).abs()),
    percentage: Value(_asInt(attrs['percentage'])),
    active: Value(_asBool(attrs['active']) ?? true),
    order: Value(_asInt(attrs['order']) ?? 0),
    notes: Value(_asString(attrs['notes'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

TagsCompanion? _mapTag(Map<String, dynamic> item, DateTime syncedAt) {
  final id = _asString(item['id']);
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;

  final tag = _asString(attrs['tag'])?.trim();
  if (tag == null || tag.isEmpty) return null;

  return TagsCompanion(
    id: Value(id),
    tag: Value(tag),
    description: Value(_asString(attrs['description'])),
    date: Value(_asString(attrs['date'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

JournalLinksCompanion? _mapJournalLink(
  Map<String, dynamic> item,
  DateTime syncedAt, {
  Map<String, ({String name, String inward, String outward})> linkTypesById =
      const <String, ({String name, String inward, String outward})>{},
}) {
  final id = _asString(item['id'])?.trim();
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;
  final inwardId = _asString(attrs['inward_id'])?.trim();
  final outwardId = _asString(attrs['outward_id'])?.trim();
  if (inwardId == null ||
      inwardId.isEmpty ||
      outwardId == null ||
      outwardId.isEmpty) {
    return null;
  }
  final linkTypeId = _asString(attrs['link_type_id'])?.trim();
  final resolvedType = linkTypeId != null ? linkTypesById[linkTypeId] : null;
  final rawName = _asString(attrs['link_type_name'])?.trim();
  final linkTypeName = (rawName != null && rawName.isNotEmpty)
      ? rawName
      : (resolvedType?.name ?? 'Link');

  return JournalLinksCompanion(
    id: Value(id),
    linkTypeId: Value(linkTypeId),
    linkTypeName: Value(linkTypeName),
    inwardLabel: Value(resolvedType?.inward),
    outwardLabel: Value(resolvedType?.outward),
    inwardId: Value(inwardId),
    outwardId: Value(outwardId),
    notes: Value(_asString(attrs['notes'])),
    updatedAt: Value(_asString(attrs['updated_at'])),
    syncedAt: Value(syncedAt),
  );
}

AttachmentsCompanion? _mapRemoteAttachment(
  Map<String, dynamic> item,
  DateTime syncedAt,
) {
  final id = _asString(item['id'])?.trim();
  final attrs = item['attributes'];
  if (id == null || id.isEmpty || attrs is! Map<String, dynamic>) return null;
  final attachableId = _asString(attrs['attachable_id'])?.trim();
  final filename = _asString(attrs['filename'])?.trim();
  if (attachableId == null ||
      attachableId.isEmpty ||
      filename == null ||
      filename.isEmpty) {
    return null;
  }
  final attachableType =
      _asString(attrs['attachable_type'])?.trim() ?? 'TransactionJournal';
  final created = _parseDate(attrs['created_at']) ?? syncedAt;
  final updated = _parseDate(attrs['updated_at']) ?? syncedAt;

  return AttachmentsCompanion(
    localId: Value('remote:$id'),
    remoteId: Value(id),
    attachableType: Value(attachableType),
    attachableId: Value(attachableId),
    filename: Value(filename),
    title: Value(_asString(attrs['title'])),
    notes: Value(_asString(attrs['notes'])),
    mime: Value(_asString(attrs['mime'])),
    size: Value(_asInt(attrs['size'])),
    downloadUrl: Value(_asString(attrs['download_url'])),
    syncState: const Value(SyncStates.synced),
    lastError: const Value(null),
    createdAt: Value(created),
    updatedAt: Value(updated),
  );
}
