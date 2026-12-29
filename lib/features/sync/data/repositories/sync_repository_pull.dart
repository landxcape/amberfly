part of 'sync_repository_impl.dart';

extension _SyncRepositoryPull on SyncRepositoryImpl {
  Future<int> _pullAll({
    required bool full,
    required Set<String> protectedRemoteTxIds,
    required Set<String> protectedRemoteAttachmentIds,
  }) async {
    final now = DateTime.now().toUtc();
    var pulled = 0;

    pulled += await _pullCurrencies();
    pulled += await _pullAccounts(now);
    pulled += await _pullCategories(now);
    pulled += await _pullBudgets(now);
    pulled += await _pullBudgetLimits(now);
    pulled += await _pullBills(now);
    pulled += await _pullPiggyBanks(now);
    pulled += await _pullTags(now);
    pulled += await _pullJournalLinks(now);
    pulled += await _pullAttachments(
      now,
      protectedRemoteIds: protectedRemoteAttachmentIds,
    );
    pulled += await _pullTransactions(
      now,
      full: full,
      protectedRemoteIds: protectedRemoteTxIds,
    );

    return pulled;
  }

  Future<int> _pullCurrencies() async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};

    while (page <= totalPages) {
      final json = await _remote.getCurrencies(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <CurrenciesCompanion>[];
      CurrenciesCompanion? primaryCurrency;
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapCurrency(item);
        if (mapped == null) continue;
        if (seenIds.add(mapped.id.value)) {
          hasNewId = true;
        }
        rows.add(mapped);
        if (mapped.isPrimary.value) {
          primaryCurrency = mapped;
        }
      }

      if (!hasNewId) break;
      await _local.upsertCurrencies(rows);
      if (primaryCurrency != null) {
        await _local.setSetting(StorageKeys.primaryCurrencyCode, primaryCurrency.code.value);
        await _local.setSetting(StorageKeys.primaryCurrencySymbol, primaryCurrency.symbol.value);
        await _local.setSetting(
          StorageKeys.primaryCurrencyDecimals,
          primaryCurrency.decimalPlaces.value.toString(),
        );
      }
      count += rows.length;
      page++;
    }

    return count;
  }

  Future<int> _pullAccounts(DateTime syncedAt) async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getAccounts(type: 'all', page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <AccountsCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapAccount(item, syncedAt);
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
      await _local.upsertAccounts(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneAccountsNotIn(seenIds);
    }

    return count;
  }

  Future<int> _pullCategories(DateTime syncedAt) async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getCategories(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <CategoriesCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapCategory(item, syncedAt);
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
      await _local.upsertCategories(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneCategoriesNotIn(seenIds);
    }

    return count;
  }

  Future<int> _pullBudgets(DateTime syncedAt) async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getBudgets(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <BudgetsCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapBudget(item, syncedAt);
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
      await _local.upsertBudgets(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneBudgetsNotIn(seenIds);
    }

    return count;
  }

  Future<int> _pullBudgetLimits(DateTime syncedAt) async {
    final windowStart = DateTime.utc(syncedAt.year - 1, syncedAt.month, 1);
    final windowEndInclusive = DateTime.utc(syncedAt.year, syncedAt.month + 2, 0);
    final windowEndExclusive = DateTime.utc(syncedAt.year, syncedAt.month + 2, 1);
    final startParam = _formatApiDate(windowStart);
    final endParam = _formatApiDate(windowEndInclusive);

    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getBudgetLimits(
        start: startParam,
        end: endParam,
        page: page == 1 ? null : page,
      );
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <BudgetLimitsCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapBudgetLimit(item, syncedAt);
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
      await _local.upsertBudgetLimits(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneBudgetLimitsInRangeNotIn(
        start: windowStart,
        endExclusive: windowEndExclusive,
        remoteIds: seenIds,
      );
    }

    return count;
  }

  Future<int> _pullBills(DateTime syncedAt) async {
    final windowStart = DateTime.utc(syncedAt.year, syncedAt.month - 1, 1);
    final windowEndInclusive = DateTime.utc(syncedAt.year, syncedAt.month + 2, 0);
    final startParam = _formatApiDate(windowStart);
    final endParam = _formatApiDate(windowEndInclusive);

    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getBills(
        start: startParam,
        end: endParam,
        page: page == 1 ? null : page,
      );
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <BillsCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapBill(item, syncedAt);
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
      await _local.upsertBills(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneBillsNotIn(seenIds);
    }

    return count;
  }

  Future<int> _pullPiggyBanks(DateTime syncedAt) async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getPiggyBanks(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <PiggyBanksCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapPiggyBank(item, syncedAt);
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
      await _local.upsertPiggyBanks(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.prunePiggyBanksNotIn(seenIds);
    }

    return count;
  }

  Future<int> _pullTags(DateTime syncedAt) async {
    var count = 0;
    var page = 1;
    var totalPages = 1;
    final seenIds = <String>{};
    var completedCleanly = true;

    while (page <= totalPages) {
      final json = await _remote.getTags(page: page);
      totalPages = SyncMappers.extractTotalPages(json);
      final items = SyncMappers.extractDataList(json);
      if (items.isEmpty) break;

      final rows = <TagsCompanion>[];
      var hasNewId = false;

      for (final item in items) {
        final mapped = SyncMappers.mapTag(item, syncedAt);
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
      await _local.upsertTags(rows);
      count += rows.length;
      page++;
    }

    if (completedCleanly) {
      await _local.pruneTagsNotIn(seenIds);
    }

    return count;
  }
}
