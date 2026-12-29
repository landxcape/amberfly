part of 'transactions_local_data_source.dart';

mixin _TransactionsLocalQueriesMixin {
  AppDatabase get _db;

  Future<EditorDefaults> getEditorDefaults() async {
    final settings = await _loadSettingsMap();
    final allActiveAccounts = await (_db.select(_db.accounts)
          ..where((a) => a.active.equals(true))
          ..orderBy([(a) => OrderingTerm(expression: a.name)]))
        .get();
    final categories = await (_db.select(_db.categories)
          ..orderBy([(c) => OrderingTerm(expression: c.name)]))
        .get();
    final recentTx = await (_db.select(_db.transactions)
          ..where((t) => t.isDeleted.equals(false) & t.categoryId.isNotNull())
          ..orderBy(
            [(t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc)],
          ))
        .get();
    final allTxForDelta = await (_db.select(_db.transactions)
          ..where((t) => t.syncState.isNotValue(SyncStates.synced)))
        .get();

    final piggyRows = await (_db.select(_db.piggyBanks)
          ..where((p) => p.active.equals(true))
          ..orderBy([(p) => OrderingTerm(expression: p.name)]))
        .get();
    final currencyRows = await (_db.select(_db.currencies)
          ..where((c) => c.enabled.equals(true))
          ..orderBy([(c) => OrderingTerm(expression: c.code)]))
        .get();

    final defaults = buildEditorDefaultsFromRows(
      settings: settings,
      allActiveAccounts: allActiveAccounts,
      categories: categories,
      recentTx: recentTx,
      allTxForDelta: allTxForDelta,
    );
    final iconMap = _decodeCategoryIcons(
      settings[StorageKeys.categoryIconsJson],
    );
    final expenseCounterparties = <String>[
      for (final a in allActiveAccounts)
        if (a.type == FireflyAccountTypes.expense && a.name.trim().isNotEmpty)
          a.name.trim(),
    ];
    final revenueCounterparties = <String>[
      for (final a in allActiveAccounts)
        if (a.type == FireflyAccountTypes.revenue && a.name.trim().isNotEmpty)
          a.name.trim(),
    ];
    return defaults.copyWith(
      categories: iconMap.isEmpty
          ? defaults.categories
          : [
              for (final c in defaults.categories)
                iconMap.containsKey(c.id)
                    ? c.copyWith(iconKey: iconMap[c.id])
                    : c,
            ],
      mruCategories: iconMap.isEmpty
          ? defaults.mruCategories
          : [
              for (final c in defaults.mruCategories)
                iconMap.containsKey(c.id)
                    ? c.copyWith(iconKey: iconMap[c.id])
                    : c,
            ],
      piggyBanks: [
        for (final p in piggyRows)
          EditorPiggyBankOption(
            id: p.id,
            name: p.name,
            currentAmountMinor: p.currentAmountMinor,
            targetAmountMinor: p.targetAmountMinor,
            currencySymbol: p.currencySymbol,
            currencyDecimalPlaces: p.currencyDecimalPlaces,
          ),
      ],
      currencies: [
        for (final c in currencyRows)
          EditorCurrencyOption(
            id: c.id,
            code: c.code,
            symbol: c.symbol,
            decimalPlaces: c.decimalPlaces,
          ),
      ],
      expenseCounterparties: expenseCounterparties,
      revenueCounterparties: revenueCounterparties,
    );
  }

  static Map<String, String> _decodeCategoryIcons(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const <String, String>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const <String, String>{};
      return <String, String>{
        for (final entry in decoded.entries)
          if (entry.key is String &&
              entry.value is String &&
              (entry.key as String).trim().isNotEmpty &&
              (entry.value as String).trim().isNotEmpty)
            (entry.key as String).trim():
                (entry.value as String).trim().toLowerCase(),
      };
    } on FormatException {
      return const <String, String>{};
    }
  }

  Future<List<EditorBudgetOption>> getBudgets() async {
    final rows = await (_db.select(_db.budgets)
          ..where((b) => b.active.equals(true))
          ..orderBy([
            (b) => OrderingTerm(expression: b.order),
            (b) => OrderingTerm(expression: b.name),
          ]))
        .get();
    return rows
        .map((b) => EditorBudgetOption(id: b.id, name: b.name, active: b.active))
        .toList();
  }

  Future<List<String>> getTags() async {
    final syncedRows = await (_db.select(_db.tags)
          ..orderBy([(t) => OrderingTerm(expression: t.tag)]))
        .get();
    final txTagRows = await (_db.select(_db.transactions)
          ..where((t) => t.isDeleted.equals(false) & t.tagsJson.isNotNull()))
        .get();

    final seenLower = <String>{};
    final result = <String>[];
    void addTag(String raw) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) return;
      if (seenLower.add(trimmed.toLowerCase())) {
        result.add(trimmed);
      }
    }

    for (final row in syncedRows) {
      addTag(row.tag);
    }
    for (final tx in txTagRows) {
      for (final tag in decodeTransactionTags(tx.tagsJson)) {
        addTag(tag);
      }
    }

    result.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return result;
  }

  Future<LedgerSummary> getLedgerSummary() async {
    final settings = await _loadSettingsMap();
    final accounts = await _db.select(_db.accounts).get();
    final allTx = await _db.select(_db.transactions).get();
    final queueRows = await (_db.select(_db.syncQueue)
          ..where((q) => q.status.isNotValue(SyncQueueStatus.completed)))
        .get();

    return buildLedgerSummaryFromRows(
      settings: settings,
      accounts: accounts,
      allTx: allTx,
      queueRows: queueRows,
      now: DateTime.now(),
    );
  }

  Future<int> getPriorNetMinor(DateTime beforeDate) async {
    final settings = await _loadSettingsMap();
    final currencyCode = settings[StorageKeys.primaryCurrencyCode] ??
        AppConstants.fallbackCurrencyCode;

    final t = _db.transactions;
    final effectiveAmount = coalesce<int>([t.pcAmountMinor, t.amountMinor]);
    final sumExpr = effectiveAmount.sum();
    final query = _db.selectOnly(t)
      ..addColumns([t.type, sumExpr])
      ..where(
        t.isDeleted.equals(false) &
            t.date.isSmallerThanValue(beforeDate) &
            t.type.isIn(const <String>[
              TransactionTypes.deposit,
              TransactionTypes.withdrawal,
            ]) &
            (t.currencyCode.equals(currencyCode) | t.pcAmountMinor.isNotNull()),
      )
      ..groupBy([t.type]);

    final rows = await query.get();
    var income = 0;
    var expense = 0;
    for (final row in rows) {
      final type = row.read(t.type);
      final total = (row.read(sumExpr) ?? 0).abs();
      if (type == TransactionTypes.deposit) {
        income += total;
      } else if (type == TransactionTypes.withdrawal) {
        expense += total;
      }
    }
    return income - expense;
  }

  Future<bool> getHideBalances() async {
    final row = await (_db.select(_db.appSettings)
          ..where((s) => s.key.equals(StorageKeys.hideBalances)))
        .getSingleOrNull();
    return row?.value == 'true';
  }

  Future<void> setHideBalances(bool value) async {
    await _upsertSetting(
      StorageKeys.hideBalances,
      value.toString(),
      DateTime.now(),
    );
  }

  Future<({PeriodMode mode, bool showTotal, bool carryOver})>
      getRecordsDisplayPrefs() async {
    final settings = await _loadSettingsMap();
    final modeName = settings[StorageKeys.recordsPeriodMode];
    final mode = PeriodMode.values.where((m) => m.name == modeName).firstOrNull ??
        PeriodMode.monthly;
    final showTotal = settings[StorageKeys.recordsShowTotal] != 'false';
    final carryOver = settings[StorageKeys.recordsCarryOver] == 'true';
    return (mode: mode, showTotal: showTotal, carryOver: carryOver);
  }

  Future<void> setRecordsDisplayPrefs({
    required PeriodMode mode,
    required bool showTotal,
    required bool carryOver,
  }) async {
    final now = DateTime.now();
    await _upsertSetting(StorageKeys.recordsPeriodMode, mode.name, now);
    await _upsertSetting(StorageKeys.recordsShowTotal, showTotal.toString(), now);
    await _upsertSetting(StorageKeys.recordsCarryOver, carryOver.toString(), now);
  }

  Future<Map<String, String>> _loadSettingsMap() async {
    final rows = await _db.select(_db.appSettings).get();
    return <String, String>{for (final row in rows) row.key: row.value};
  }

  Future<void> _upsertSetting(String key, String value, DateTime now) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(key: key, value: value, updatedAt: now),
        );
  }
}
