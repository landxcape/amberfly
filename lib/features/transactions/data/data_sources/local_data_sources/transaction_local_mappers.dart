import 'dart:convert';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:drift/drift.dart';

SimpleSelectStatement<$TransactionsTable, Transaction>
    buildFilteredTransactionsQuery(
  AppDatabase db,
  TransactionFilter? filter,
) {
  final asc = filter?.sortAscending ?? false;
  final mode = asc ? OrderingMode.asc : OrderingMode.desc;
  final query = db.select(db.transactions)
    ..where((t) => t.isDeleted.equals(false))
    ..orderBy([
      (t) => OrderingTerm(expression: t.date, mode: mode),
      (t) => OrderingTerm(expression: t.createdAt, mode: mode),
      (t) => OrderingTerm(expression: t.localId, mode: mode),
    ]);

  if (filter?.type != null && filter!.type!.isNotEmpty) {
    query.where((t) => t.type.equals(filter.type!));
  }

  if (filter?.accountId != null && filter!.accountId!.isNotEmpty) {
    final accountId = filter.accountId!;
    query.where(
      (t) => t.sourceId.equals(accountId) | t.destinationId.equals(accountId),
    );
  }

  if (filter?.categoryId != null && filter!.categoryId!.isNotEmpty) {
    query.where((t) => t.categoryId.equals(filter.categoryId!));
  }

  if (filter?.unbudgetedOnly == true) {
    query.where((t) => t.budgetId.isNull() | t.budgetId.equals(''));
  } else if (filter?.budgetId != null && filter!.budgetId!.isNotEmpty) {
    query.where((t) => t.budgetId.equals(filter.budgetId!));
  }

  final tagFilter = filter?.tag?.trim();
  if (tagFilter != null && tagFilter.isNotEmpty) {
    // Match exact JSON array element so "travel" never collides with "travel-2026".
    final escaped = tagFilter.toLowerCase().replaceAll('"', r'\"');
    query.where((t) => t.tagsJson.lower().like('%"$escaped"%'));
  }

  if (filter?.startDate != null) {
    query.where((t) => t.date.isBiggerOrEqualValue(filter!.startDate!));
  }
  if (filter?.endDate != null) {
    query.where((t) => t.date.isSmallerThanValue(filter!.endDate!));
  } else if (filter?.month != null) {
    final m = filter!.month!;
    final start = DateTime(m.year, m.month);
    final end = DateTime(m.year, m.month + 1);
    query.where(
      (t) =>
          t.date.isBiggerOrEqualValue(start) & t.date.isSmallerThanValue(end),
    );
  }

  if (filter?.pendingOnly == true) {
    query.where((t) => t.syncState.isNotValue(SyncStates.synced));
  }

  final search = filter?.query?.trim();
  if (search != null && search.isNotEmpty) {
    final pattern = '%${search.toLowerCase()}%';
    query.where(
      (t) =>
          t.description.lower().like(pattern) |
          t.notes.lower().like(pattern) |
          t.sourceName.lower().like(pattern) |
          t.destinationName.lower().like(pattern) |
          t.categoryName.lower().like(pattern) |
          t.budgetName.lower().like(pattern) |
          t.tagsJson.lower().like(pattern),
    );
  }

  final c = filter?.cursor;
  if (c != null) {
    query.where(
      (t) => asc
          ? (t.date.isBiggerThanValue(c.date) |
              (t.date.equals(c.date) & t.createdAt.isBiggerThanValue(c.createdAt)) |
              (t.date.equals(c.date) & t.createdAt.equals(c.createdAt) & t.localId.isBiggerThanValue(c.localId)))
          : (t.date.isSmallerThanValue(c.date) |
              (t.date.equals(c.date) & t.createdAt.isSmallerThanValue(c.createdAt)) |
              (t.date.equals(c.date) & t.createdAt.equals(c.createdAt) & t.localId.isSmallerThanValue(c.localId))),
    );
  }

  if (filter?.limit != null && filter!.limit! > 0) {
    query.limit(filter.limit!);
  }

  return query;
}

TransactionsCompanion buildTransactionInsertCompanion({
  required String localId,
  required TransactionDraft draft,
  required DateTime now,
}) {
  return TransactionsCompanion.insert(
    localId: localId,
    externalId: Value(localId),
    type: draft.type,
    date: draft.date,
    amountMinor: draft.amountMinor,
    foreignAmountMinor: Value(draft.foreignAmountMinor),
    currencyId: Value(draft.currencyId),
    currencyCode: draft.currencyCode,
    currencySymbol: draft.currencySymbol,
    currencyDecimalPlaces: Value(draft.currencyDecimalPlaces),
    foreignCurrencyCode: Value(draft.foreignCurrencyCode),
    foreignCurrencySymbol: Value(draft.foreignCurrencySymbol),
    foreignCurrencyDecimalPlaces: Value(draft.foreignCurrencyDecimalPlaces),
    sourceId: Value(draft.sourceId),
    sourceName: Value(draft.sourceName),
    sourceType: Value(draft.sourceType),
    destinationId: Value(draft.destinationId),
    destinationName: Value(draft.destinationName),
    destinationType: Value(draft.destinationType),
    categoryId: Value(draft.categoryId),
    categoryName: Value(draft.categoryName),
    budgetId: Value(draft.budgetId),
    budgetName: Value(draft.budgetName),
    piggyBankId: Value(draft.piggyBankId),
    piggyBankName: Value(draft.piggyBankName),
    description: draft.description,
    notes: Value(draft.notes),
    tagsJson: Value(jsonEncode(draft.tags)),
    reconciled: Value(draft.reconciled),
    isDeleted: const Value(false),
    syncState: const Value(SyncStates.pendingCreate),
    createdAt: now,
    updatedAt: now,
  );
}

TransactionsCompanion buildTransactionUpdateCompanion({
  required String preservedExternalId,
  required TransactionDraft draft,
  required String nextSyncState,
  required DateTime now,
}) {
  return TransactionsCompanion(
    externalId: Value(preservedExternalId),
    type: Value(draft.type),
    date: Value(draft.date),
    amountMinor: Value(draft.amountMinor),
    foreignAmountMinor: Value(draft.foreignAmountMinor),
    currencyId: Value(draft.currencyId),
    currencyCode: Value(draft.currencyCode),
    currencySymbol: Value(draft.currencySymbol),
    currencyDecimalPlaces: Value(draft.currencyDecimalPlaces),
    foreignCurrencyCode: Value(draft.foreignCurrencyCode),
    foreignCurrencySymbol: Value(draft.foreignCurrencySymbol),
    foreignCurrencyDecimalPlaces: Value(draft.foreignCurrencyDecimalPlaces),
    sourceId: Value(draft.sourceId),
    sourceName: Value(draft.sourceName),
    sourceType: Value(draft.sourceType),
    destinationId: Value(draft.destinationId),
    destinationName: Value(draft.destinationName),
    destinationType: Value(draft.destinationType),
    categoryId: Value(draft.categoryId),
    categoryName: Value(draft.categoryName),
    budgetId: Value(draft.budgetId),
    budgetName: Value(draft.budgetName),
    piggyBankId: Value(draft.piggyBankId),
    piggyBankName: Value(draft.piggyBankName),
    description: Value(draft.description),
    notes: Value(draft.notes),
    tagsJson: Value(jsonEncode(draft.tags)),
    reconciled: Value(draft.reconciled),
    syncState: Value(nextSyncState),
    lastError: const Value(null),
    updatedAt: Value(now),
  );
}

TransactionDraft transactionDraftFromRow(Transaction row) {
  return TransactionDraft(
    type: row.type,
    date: row.date,
    amountMinor: row.amountMinor,
    foreignAmountMinor: row.foreignAmountMinor,
    currencyId: row.currencyId,
    currencyCode: row.currencyCode,
    currencySymbol: row.currencySymbol,
    currencyDecimalPlaces: row.currencyDecimalPlaces,
    foreignCurrencyCode: row.foreignCurrencyCode,
    foreignCurrencySymbol: row.foreignCurrencySymbol,
    foreignCurrencyDecimalPlaces: row.foreignCurrencyDecimalPlaces,
    sourceId: row.sourceId,
    sourceName: row.sourceName,
    sourceType: row.sourceType,
    destinationId: row.destinationId,
    destinationName: row.destinationName,
    destinationType: row.destinationType,
    categoryId: row.categoryId,
    categoryName: row.categoryName,
    budgetId: row.budgetId,
    budgetName: row.budgetName,
    piggyBankId: row.piggyBankId,
    piggyBankName: row.piggyBankName,
    description: row.description,
    notes: row.notes,
    tags: decodeTransactionTags(row.tagsJson),
    reconciled: row.reconciled,
  );
}

EditorDefaults buildEditorDefaultsFromRows({
  required Map<String, String> settings,
  required List<Account> allActiveAccounts,
  required List<Category> categories,
  required List<Transaction> recentTx,
  required List<Transaction> allTxForDelta,
}) {
  // Wallet/account picker shows real asset and liability accounts only (never cash/merchants/system).
  final accounts = allActiveAccounts
      .where((a) => FireflyAccountTypes.isAssetOrLiability(a.type))
      .toList();

  final expenseCatIds = <String>{};
  final incomeCatIds = <String>{};
  final transferCatIds = <String>{};
  for (final tx in recentTx) {
    final cid = tx.categoryId;
    if (cid == null || cid.isEmpty) continue;
    switch (tx.type) {
      case TransactionTypes.withdrawal:
        expenseCatIds.add(cid);
      case TransactionTypes.deposit:
        incomeCatIds.add(cid);
      case TransactionTypes.transfer:
        transferCatIds.add(cid);
    }
  }

  final catById = <String, EditorCategoryOption>{
    for (final c in categories)
      c.id: EditorCategoryOption(
        id: c.id,
        name: c.name,
        usedForExpense: expenseCatIds.contains(c.id),
        usedForIncome: incomeCatIds.contains(c.id),
        usedForTransfer: transferCatIds.contains(c.id),
      ),
  };
  final mru = <EditorCategoryOption>[];
  final seenCat = <String>{};
  for (final tx in recentTx) {
    final id = tx.categoryId;
    if (id == null || id.isEmpty || !seenCat.add(id)) continue;
    final opt = catById[id];
    if (opt != null) {
      mru.add(opt);
      if (mru.length >= 12) break;
    }
  }
  if (mru.length < 6) {
    for (final c in categories) {
      if (!seenCat.add(c.id)) continue;
      mru.add(catById[c.id]!);
      if (mru.length >= 6) break;
    }
  }

  final lastType = settings[StorageKeys.lastUsedTransactionType];
  final validType = (lastType != null && TransactionTypes.userEditable.contains(lastType))
      ? lastType
      : TransactionTypes.withdrawal;
  final currencyCode = settings[StorageKeys.primaryCurrencyCode] ?? AppConstants.fallbackCurrencyCode;
  final currencySymbol = settings[StorageKeys.primaryCurrencySymbol] ?? AppConstants.fallbackCurrencySymbol;
  final decimalPlaces = int.tryParse(settings[StorageKeys.primaryCurrencyDecimals] ?? '') ?? AppConstants.defaultDecimalPlaces;

  final pendingDeltas = <String, int>{};
  for (final tx in allTxForDelta) {
    if (tx.isDeleted) {
      if (tx.syncState == SyncStates.pendingDelete) {
        applySignedAccountDelta(pendingDeltas, tx: tx, multiplier: -1);
      }
    } else if (tx.syncState == SyncStates.pendingCreate ||
        (tx.syncState == SyncStates.failed &&
            (tx.remoteId == null || tx.remoteId!.isEmpty))) {
      applySignedAccountDelta(pendingDeltas, tx: tx, multiplier: 1);
    }
  }

  return EditorDefaults(
    lastType: validType,
    lastSourceId: settings[StorageKeys.lastUsedSourceAccountId],
    lastDestinationId: settings[StorageKeys.lastUsedDestinationAccountId],
    lastCategoryId: settings[StorageKeys.lastUsedCategoryId],
    currencyCode: currencyCode,
    currencySymbol: currencySymbol,
    currencyDecimalPlaces: decimalPlaces,
    accounts: accounts
        .map(
          (a) => EditorAccountOption(
            id: a.id,
            name: a.name,
            type: a.type,
            currencyCode: a.currencyCode,
            currencySymbol: a.currencySymbol,
            currencyDecimalPlaces: a.currencyDecimalPlaces,
            currentBalanceMinor:
                (a.pcCurrentBalanceMinor ?? a.currentBalanceMinor) +
                    (pendingDeltas[a.id] ?? 0),
          ),
        )
        .toList(),
    categories: categories.map((c) => catById[c.id]!).toList(),
    mruCategories: mru,
  );
}

LedgerSummary buildLedgerSummaryFromRows({
  required Map<String, String> settings,
  required List<Account> accounts,
  required List<Transaction> allTx,
  required List<SyncQueueData> queueRows,
  required DateTime now,
}) {
  final currencyCode = settings[StorageKeys.primaryCurrencyCode] ?? AppConstants.fallbackCurrencyCode;
  final currencySymbol = settings[StorageKeys.primaryCurrencySymbol] ?? AppConstants.fallbackCurrencySymbol;
  final decimalPlaces = int.tryParse(settings[StorageKeys.primaryCurrencyDecimals] ?? '') ?? AppConstants.defaultDecimalPlaces;

  final pendingDeltaByAccount = <String, int>{};
  var monthIncome = 0;
  var monthExpense = 0;

  for (final tx in allTx) {
    final matchesPrimaryCurrency = tx.currencyCode == currencyCode || tx.pcAmountMinor != null;
    if (tx.isDeleted) {
      if (tx.syncState == SyncStates.pendingDelete && matchesPrimaryCurrency) {
        applySignedAccountDelta(pendingDeltaByAccount, tx: tx, multiplier: -1);
      }
      continue;
    }
    if (matchesPrimaryCurrency && tx.date.year == now.year && tx.date.month == now.month) {
      final amount = (tx.pcAmountMinor ?? tx.amountMinor).abs();
      if (tx.type == TransactionTypes.deposit) {
        monthIncome += amount;
      } else if (tx.type == TransactionTypes.withdrawal) {
        monthExpense += amount;
      }
    }
    final isUnsyncedNew = tx.remoteId == null || tx.remoteId!.isEmpty;
    if (matchesPrimaryCurrency &&
        (tx.syncState == SyncStates.pendingCreate ||
            (tx.syncState == SyncStates.failed && isUnsyncedNew))) {
      applySignedAccountDelta(pendingDeltaByAccount, tx: tx, multiplier: 1);
    }
  }

  var totalNetWorth = 0;
  for (final account in accounts) {
    final matchesPrimaryCurrency = account.currencyCode == currencyCode ||
        account.pcCurrentBalanceMinor != null;
    if (!matchesPrimaryCurrency) continue;

    final synced =
        account.pcCurrentBalanceMinor ?? account.currentBalanceMinor;
    final pendingDelta = pendingDeltaByAccount[account.id] ?? 0;
    final live = synced + pendingDelta;

    if (account.includeNetWorth &&
        (account.type == FireflyAccountTypes.asset ||
            account.type == FireflyAccountTypes.cash ||
            account.type == FireflyAccountTypes.liability ||
            account.type == FireflyAccountTypes.liabilities)) {
      totalNetWorth += live;
    }
  }

  final pendingCount = queueRows
      .where(
        (r) =>
            r.status == SyncQueueStatus.pending ||
            r.status == SyncQueueStatus.inProgress,
      )
      .length;
  final failedCount =
      queueRows.where((r) => r.status == SyncQueueStatus.failed).length;

  final lastSyncedRaw = settings[StorageKeys.lastSyncedAt];
  final lastSyncedAt =
      lastSyncedRaw != null ? DateTime.tryParse(lastSyncedRaw) : null;

  return LedgerSummary(
    totalNetWorthMinor: totalNetWorth,
    monthIncomeMinor: monthIncome,
    monthExpenseMinor: monthExpense,
    currencyCode: currencyCode,
    currencySymbol: currencySymbol,
    decimalPlaces: decimalPlaces,
    lastSyncedAt: lastSyncedAt,
    pendingCount: pendingCount,
    failedCount: failedCount,
  );
}

void applySignedAccountDelta(
  Map<String, int> deltas, {
  required Transaction tx,
  required int multiplier,
}) {
  applySignedAccountDeltaFields(
    deltas,
    type: tx.type,
    amountMinor: tx.pcAmountMinor ?? tx.amountMinor,
    sourceId: tx.sourceId,
    destinationId: tx.destinationId,
    multiplier: multiplier,
  );
}

void applySignedAccountDeltaFields(
  Map<String, int> deltas, {
  required String type,
  required int amountMinor,
  String? sourceId,
  String? destinationId,
  required int multiplier,
}) {
  final amount = amountMinor.abs() * multiplier;
  switch (type) {
    case TransactionTypes.deposit:
      if (destinationId != null && destinationId.isNotEmpty) {
        deltas[destinationId] = (deltas[destinationId] ?? 0) + amount;
      }
    case TransactionTypes.withdrawal:
      if (sourceId != null && sourceId.isNotEmpty) {
        deltas[sourceId] = (deltas[sourceId] ?? 0) - amount;
      }
    case TransactionTypes.transfer:
    case TransactionTypes.reconciliation:
      if (sourceId != null && sourceId.isNotEmpty) {
        deltas[sourceId] = (deltas[sourceId] ?? 0) - amount;
      }
      if (destinationId != null && destinationId.isNotEmpty) {
        deltas[destinationId] = (deltas[destinationId] ?? 0) + amount;
      }
  }
}

Map<String, dynamic> buildFireflyTransactionPayload({
  required String externalId,
  String? transactionJournalId,
  required TransactionDraft draft,
}) {
  final isTransfer = draft.type == TransactionTypes.transfer;
  final isReconciliation = draft.type == TransactionTypes.reconciliation;
  final clampedExternalId = FireflyTextUtils.clampShortName(externalId);
  final clampedNotes = FireflyTextUtils.clampNotes(draft.notes ?? '');
  final split = <String, dynamic>{
    'type': draft.type,
    'date': draft.date.toIso8601String(),
    'amount': MoneyUtils.toApiDecimalString(
      draft.amountMinor.abs(),
      decimalPlaces: draft.currencyDecimalPlaces,
    ),
    'description': FireflyTextUtils.clampDescription(draft.description),
    'currency_code': draft.currencyCode,
    if (clampedExternalId.isNotEmpty) 'external_id': clampedExternalId,
    'reconciled': draft.reconciled,
    'tags': FireflyTextUtils.clampTags(draft.tags),
    if (transactionJournalId != null && transactionJournalId.isNotEmpty)
      'transaction_journal_id': transactionJournalId,
    if (draft.currencyId != null && draft.currencyId!.isNotEmpty)
      'currency_id': draft.currencyId,
    if (clampedNotes.isNotEmpty) 'notes': clampedNotes,
  };

  final sourceId = draft.sourceId?.trim() ?? '';
  final sourceName = FireflyTextUtils.clampShortName(draft.sourceName ?? '');
  if (sourceId.isNotEmpty) {
    split['source_id'] = sourceId;
  } else if (!isReconciliation && sourceName.isNotEmpty) {
    // Omit reconciliation counterparty name so Firefly auto-resolves it without 422.
    split['source_name'] = sourceName;
  }

  final destId = draft.destinationId?.trim() ?? '';
  final destName = FireflyTextUtils.clampShortName(draft.destinationName ?? '');
  if (destId.isNotEmpty) {
    split['destination_id'] = destId;
  } else if (!isReconciliation && destName.isNotEmpty) {
    split['destination_name'] = destName;
  }

  if (!isReconciliation) {
    final categoryId = draft.categoryId?.trim() ?? '';
    final categoryName =
        FireflyTextUtils.clampShortName(draft.categoryName ?? '');
    if (categoryId.isNotEmpty) split['category_id'] = categoryId;
    if (categoryName.isNotEmpty) split['category_name'] = categoryName;
  }

  final budgetName = FireflyTextUtils.clampShortName(draft.budgetName ?? '');
  if (draft.budgetId != null && draft.budgetId!.trim().isNotEmpty) {
    split['budget_id'] = draft.budgetId!.trim();
  } else if (transactionJournalId != null && transactionJournalId.isNotEmpty) {
    split['budget_id'] = null;
  } else if (budgetName.isNotEmpty) {
    split['budget_name'] = budgetName;
  }

  final foreignCode = draft.foreignCurrencyCode?.trim() ?? '';
  if (draft.foreignAmountMinor != null &&
      draft.foreignAmountMinor! > 0 &&
      foreignCode.isNotEmpty) {
    final foreignDecimals =
        draft.foreignCurrencyDecimalPlaces ?? draft.currencyDecimalPlaces;
    split['foreign_amount'] = MoneyUtils.toApiDecimalString(
      draft.foreignAmountMinor!.abs(),
      decimalPlaces: foreignDecimals,
    );
    split['foreign_currency_code'] = foreignCode;
  }

  if (isTransfer) {
    final piggyId = draft.piggyBankId?.trim() ?? '';
    final piggyName =
        FireflyTextUtils.clampShortName(draft.piggyBankName ?? '');
    if (piggyId.isNotEmpty) {
      split['piggy_bank_id'] = piggyId;
    } else if (piggyName.isNotEmpty) {
      split['piggy_bank_name'] = piggyName;
    }
  }

  return <String, dynamic>{
    'error_if_duplicate_hash': false,
    'apply_rules': !isReconciliation,
    'fire_webhooks': false,
    'transactions': <Map<String, dynamic>>[split],
  };
}

TransactionEntity mapTransactionRowToEntity(Transaction row) {
  return TransactionEntity(
    localId: row.localId,
    externalId: row.externalId,
    remoteId: row.remoteId,
    transactionJournalId: row.transactionJournalId,
    type: row.type,
    date: row.date,
    amountMinor: row.amountMinor,
    pcAmountMinor: row.pcAmountMinor,
    foreignAmountMinor: row.foreignAmountMinor,
    currencyId: row.currencyId,
    currencyCode: row.currencyCode,
    currencySymbol: row.currencySymbol,
    currencyDecimalPlaces: row.currencyDecimalPlaces,
    foreignCurrencyCode: row.foreignCurrencyCode,
    foreignCurrencySymbol: row.foreignCurrencySymbol,
    foreignCurrencyDecimalPlaces: row.foreignCurrencyDecimalPlaces,
    primaryCurrencyCode: row.primaryCurrencyCode,
    primaryCurrencySymbol: row.primaryCurrencySymbol,
    primaryCurrencyDecimalPlaces: row.primaryCurrencyDecimalPlaces,
    sourceId: row.sourceId,
    sourceName: row.sourceName,
    sourceType: row.sourceType,
    destinationId: row.destinationId,
    destinationName: row.destinationName,
    destinationType: row.destinationType,
    categoryId: row.categoryId,
    categoryName: row.categoryName,
    budgetId: row.budgetId,
    budgetName: row.budgetName,
    piggyBankId: row.piggyBankId,
    piggyBankName: row.piggyBankName,
    description: row.description,
    notes: row.notes,
    tags: decodeTransactionTags(row.tagsJson),
    reconciled: row.reconciled,
    isDeleted: row.isDeleted,
    splitCount: row.splitCount,
    syncState: row.syncState,
    lastError: row.lastError,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

List<String> decodeTransactionTags(String? raw) {
  if (raw == null || raw.isEmpty) return const <String>[];
  try {
    final decoded = jsonDecode(raw);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList();
    }
  } catch (_) {
    return const <String>[];
  }
  return const <String>[];
}
