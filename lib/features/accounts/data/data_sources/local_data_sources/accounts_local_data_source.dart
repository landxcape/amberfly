import 'dart:async';
import 'dart:convert';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/features/accounts/presentation/widgets/liability_summary_card.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/accounts/domain/entities/account_balance_calculator.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:drift/drift.dart';

abstract interface class AccountsLocalDataSource {
  Future<AccountsSummaryEntity> getAccountsSummary();
  Future<bool> hasLocalAccounts();
  Stream<AccountsSummaryEntity> watchAccountsSummary();
  Future<AccountsSummaryEntity> upsertRemoteAccounts(List<Map<String, dynamic>> items);
  Future<AccountTransactionsPage> getAccountTransactions({
    required String accountId,
    bool sortAscending = false,
    int limit = 50,
    DateTime? cursorDate,
    String? cursorLocalId,
  });
}

class AccountsLocalDataSourceImpl implements AccountsLocalDataSource {
  const AccountsLocalDataSourceImpl(this._db);

  final AppDatabase _db;

  @override
  Future<bool> hasLocalAccounts() async {
    final row = await (_db.select(_db.accounts)..limit(1)).getSingleOrNull();
    return row != null;
  }

  @override
  Future<AccountsSummaryEntity> getAccountsSummary() async {
    final accountRows = await (_db.select(_db.accounts)
          ..orderBy([
            (t) => OrderingTerm.asc(t.type),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
    final pendingTxRows = await (_db.select(_db.transactions)
          ..where((t) => t.syncState.isNotValue(SyncStates.synced)))
        .get();

    final previousByLocalId = await _loadPreviousSnapshots(pendingTxRows);
    final deltasByAccountId = AccountBalanceCalculator.computePendingDeltas(
      pendingTxRows,
      previousByLocalId: previousByLocalId,
    );

    final entities = _mapAccountEntities(
      accountRows: accountRows,
      deltasByAccountId: deltasByAccountId,
    );

    final primaryCurrencyCode = _resolvePrimaryCurrencyCode(entities);
    final allTimeTxRows = await (_db.select(_db.transactions)
          ..where(
            (t) =>
                t.isDeleted.equals(false) &
                (t.type.equals(TransactionTypes.withdrawal) |
                    t.type.equals(TransactionTypes.deposit)),
          ))
        .get();
    final excludedAccountIds =
        AccountBalanceCalculator.excludedBalanceAccountIds(accountRows);
    final allTimeTotals = AccountBalanceCalculator.computeAllTimeTotals(
      allTimeTxRows,
      primaryCurrencyCode: primaryCurrencyCode,
      excludedAccountIds: excludedAccountIds,
    );

    final summary = AccountBalanceCalculator.computeSummary(
      accounts: entities,
      allTimeExpenseMinor: allTimeTotals.expenseMinor,
      allTimeIncomeMinor: allTimeTotals.incomeMinor,
    );
    final piggyBanks = await _loadActivePiggyBanks();
    final nextLoanDueDate = await _loadNextLoanDueDate(entities);
    return summary.copyWith(
      nextLoanDueDate: nextLoanDueDate,
      piggyBanks: piggyBanks,
    );
  }

  Future<List<PiggyBankSummaryItem>> _loadActivePiggyBanks() async {
    final rows = await (_db.select(_db.piggyBanks)
          ..where((p) => p.active.equals(true))
          ..orderBy([
            (p) => OrderingTerm.asc(p.order),
            (p) => OrderingTerm.asc(p.name),
          ]))
        .get();
    return rows
        .map(
          (row) => PiggyBankSummaryItem(
            id: row.id,
            name: row.name,
            accountName: row.accountName,
            currencyCode: row.currencyCode,
            currencySymbol: row.currencySymbol,
            currencyDecimalPlaces: row.currencyDecimalPlaces,
            currentAmountMinor: row.currentAmountMinor,
            targetAmountMinor: row.targetAmountMinor,
            percentage: row.percentage,
            active: row.active,
          ),
        )
        .toList();
  }

  Future<DateTime?> _loadNextLoanDueDate(List<AccountEntity> accounts) async {
    final pair = LiabilitySummaryCard.findPair(accounts);
    if (pair == null) return null;

    final tokens = _nameTokens('${pair.liability.name} ${pair.nominee.name}');
    if (tokens.isEmpty) return null;

    final bills = await (_db.select(_db.bills)
          ..where((b) => b.active.equals(true) & b.nextExpectedMatch.isNotNull())
          ..orderBy([(b) => OrderingTerm.asc(b.nextExpectedMatch)]))
        .get();

    for (final bill in bills) {
      final lowerBill = bill.name.toLowerCase();
      if (tokens.any(lowerBill.contains)) {
        return bill.nextExpectedMatch;
      }
    }
    return null;
  }

  static Set<String> _nameTokens(String raw) {
    const ignored = <String>{'account', 'nominee', 'savings', 'saving', 'the', 'and', 'for'};
    final result = <String>{};
    for (final part in raw.toLowerCase().split(RegExp(r'[^a-z0-9]+'))) {
      if (part.length < 3) continue;
      if (ignored.contains(part)) continue;
      if (RegExp(r'^\d+$').hasMatch(part)) continue;
      result.add(part);
    }
    return result;
  }

  List<AccountEntity> _mapAccountEntities({
    required List<Account> accountRows,
    required Map<String, int> deltasByAccountId,
  }) {
    final entities = accountRows.map((row) {
      final pendingDelta = deltasByAccountId[row.id] ?? 0;
      return AccountEntity(
        id: row.id,
        name: row.name,
        type: row.type,
        accountRole: row.accountRole,
        active: row.active,
        includeNetWorth: row.includeNetWorth,
        objectHasCurrencySetting: row.objectHasCurrencySetting,
        currencyId: row.currencyId,
        currencyCode: row.currencyCode,
        currencyName: row.currencyName,
        currencySymbol: row.currencySymbol,
        currencyDecimalPlaces: row.currencyDecimalPlaces,
        primaryCurrencyCode: row.primaryCurrencyCode,
        primaryCurrencySymbol: row.primaryCurrencySymbol,
        primaryCurrencyDecimalPlaces: row.primaryCurrencyDecimalPlaces,
        currentBalanceMinor: row.currentBalanceMinor,
        pcCurrentBalanceMinor: row.pcCurrentBalanceMinor,
        pendingDeltaMinor: pendingDelta,
        liveBalanceMinor: row.currentBalanceMinor + pendingDelta,
        creditCardType: row.creditCardType,
        liabilityType: row.liabilityType,
        notes: row.notes,
        lastActivity: row.lastActivity,
      );
    }).toList();

    entities.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    return entities;
  }

  static String? _resolvePrimaryCurrencyCode(List<AccountEntity> accounts) {
    for (final a in accounts) {
      final pCode = a.primaryCurrencyCode;
      if (pCode != null && pCode.isNotEmpty) return pCode;
    }
    for (final a in accounts) {
      if (a.type == FireflyAccountTypes.asset || a.type == FireflyAccountTypes.cash) {
        return a.currencyCode;
      }
    }
    return accounts.isNotEmpty ? accounts.first.currencyCode : null;
  }

  @override
  Future<AccountTransactionsPage> getAccountTransactions({
    required String accountId,
    bool sortAscending = false,
    int limit = 50,
    DateTime? cursorDate,
    String? cursorLocalId,
  }) async {
    final accountRow = await (_db.select(_db.accounts)
          ..where((t) => t.id.equals(accountId)))
        .getSingleOrNull();

    AccountEntity? accountEntity;
    if (accountRow != null) {
      final pendingTxRows = await (_db.select(_db.transactions)
            ..where((t) => t.syncState.isNotValue(SyncStates.synced)))
          .get();
      final previousByLocalId = await _loadPreviousSnapshots(pendingTxRows);
      final deltas = AccountBalanceCalculator.computePendingDeltas(
        pendingTxRows,
        previousByLocalId: previousByLocalId,
      );
      accountEntity = _mapAccountEntities(
        accountRows: [accountRow],
        deltasByAccountId: deltas,
      ).first;
    }

    final baseFilter = _db.transactions.isDeleted.equals(false) &
        (_db.transactions.sourceId.equals(accountId) |
            _db.transactions.destinationId.equals(accountId));

    final countExp = _db.transactions.localId.count();
    final countQuery = _db.selectOnly(_db.transactions)
      ..addColumns([countExp])
      ..where(baseFilter);
    final totalCount = (await countQuery.getSingle()).read(countExp) ?? 0;

    final query = _db.select(_db.transactions)..where((t) {
        final base = t.isDeleted.equals(false) &
            (t.sourceId.equals(accountId) | t.destinationId.equals(accountId));
        if (cursorDate == null || cursorLocalId == null) {
          return base;
        }
        if (sortAscending) {
          return base &
              (t.date.isBiggerThanValue(cursorDate) |
                  (t.date.equals(cursorDate) &
                      t.localId.isBiggerThanValue(cursorLocalId)));
        }
        return base &
            (t.date.isSmallerThanValue(cursorDate) |
                (t.date.equals(cursorDate) &
                    t.localId.isSmallerThanValue(cursorLocalId)));
      });

    query.orderBy([
      (t) => sortAscending ? OrderingTerm.asc(t.date) : OrderingTerm.desc(t.date),
      (t) => sortAscending
          ? OrderingTerm.asc(t.localId)
          : OrderingTerm.desc(t.localId),
    ]);
    query.limit(limit + 1);

    final rows = await query.get();
    final hasMore = rows.length > limit;
    final pageRows = hasMore ? rows.take(limit).toList() : rows;

    final records = pageRows
        .map(
          (row) => AccountTransactionRecord(
            localId: row.localId,
            type: row.type,
            date: row.date,
            amountMinor: row.amountMinor,
            currencyCode: row.currencyCode,
            currencySymbol: row.currencySymbol,
            currencyDecimalPlaces: row.currencyDecimalPlaces,
            description: row.description,
            syncState: row.syncState,
            sourceId: row.sourceId,
            sourceName: row.sourceName,
            destinationId: row.destinationId,
            destinationName: row.destinationName,
            categoryName: row.categoryName,
            notes: row.notes,
            lastError: row.lastError,
          ),
        )
        .toList();

    final last = pageRows.isNotEmpty ? pageRows.last : null;
    return AccountTransactionsPage(
      account: accountEntity,
      records: records,
      totalCount: totalCount,
      hasMore: hasMore,
      nextCursorDate: hasMore ? last?.date : null,
      nextCursorLocalId: hasMore ? last?.localId : null,
    );
  }

  @override
  Stream<AccountsSummaryEntity> watchAccountsSummary() {
    final controller = StreamController<AccountsSummaryEntity>.broadcast();
    final subscriptions = <StreamSubscription<Object?>>[];

    Future<void> emitLatest() async {
      if (controller.isClosed) return;
      try {
        final summary = await getAccountsSummary();
        if (!controller.isClosed) {
          controller.add(summary);
        }
      } catch (e, st) {
        if (!controller.isClosed) {
          controller.addError(e, st);
        }
      }
    }

    controller.onListen = () {
      unawaited(emitLatest());
      subscriptions
        ..add(_db.select(_db.accounts).watch().listen((_) => unawaited(emitLatest())))
        ..add(_db.select(_db.piggyBanks).watch().listen((_) => unawaited(emitLatest())))
        ..add(_db.select(_db.bills).watch().listen((_) => unawaited(emitLatest())))
        ..add(
          (_db.select(_db.transactions)..where((t) => t.syncState.isNotValue(SyncStates.synced)))
              .watch()
              .listen((_) => unawaited(emitLatest())),
        );
    };

    controller.onCancel = () async {
      for (final sub in subscriptions) {
        await sub.cancel();
      }
      subscriptions.clear();
    };

    return controller.stream;
  }

  @override
  Future<AccountsSummaryEntity> upsertRemoteAccounts(List<Map<String, dynamic>> items) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      for (final item in items) {
        final companion = parseFireflyAccount(item, syncedAt: now);
        if (companion == null) continue;
        await _db.into(_db.accounts).insertOnConflictUpdate(companion);
      }
    });
    return getAccountsSummary();
  }

  /// Parses a Firefly III v6.7.8 AccountRead JSON object into a Drift companion.
  static AccountsCompanion? parseFireflyAccount(
    Map<String, dynamic> item, {
    required DateTime syncedAt,
  }) {
    final id = _asNonEmptyString(item['id']);
    final rawAttributes = item['attributes'];
    if (id == null || rawAttributes is! Map) return null;

    final attrs = Map<String, dynamic>.from(rawAttributes);
    final name = _asNonEmptyString(attrs['name']);
    final type = _asNonEmptyString(attrs['type']);
    if (name == null || type == null) return null;

    final decimalPlaces = _asInt(attrs['currency_decimal_places']) ?? 2;
    final primaryDecimalPlaces = _asInt(attrs['primary_currency_decimal_places']);
    final currencyCode = _asNonEmptyString(attrs['currency_code']) ??
        _asNonEmptyString(attrs['primary_currency_code']) ??
        'USD';
    final currencySymbol = _asNonEmptyString(attrs['currency_symbol']) ??
        _asNonEmptyString(attrs['primary_currency_symbol']) ??
        currencyCode;

    final currentBalanceMinor =
        MoneyUtils.parseToMinor(_asString(attrs['current_balance']), decimalPlaces: decimalPlaces) ?? 0;
    final pcCurrentBalanceRaw = _asString(attrs['pc_current_balance']);
    final pcCurrentBalanceMinor = pcCurrentBalanceRaw == null
        ? null
        : MoneyUtils.parseToMinor(
            pcCurrentBalanceRaw,
            decimalPlaces: primaryDecimalPlaces ?? decimalPlaces,
          );
    final openingBalanceMinor =
        MoneyUtils.parseToMinor(_asString(attrs['opening_balance']), decimalPlaces: decimalPlaces) ?? 0;
    final virtualBalanceMinor =
        MoneyUtils.parseToMinor(_asString(attrs['virtual_balance']), decimalPlaces: decimalPlaces) ?? 0;

    return AccountsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      accountRole: Value(_asString(attrs['account_role'])),
      active: Value(_asBool(attrs['active']) ?? true),
      includeNetWorth: Value(_asBool(attrs['include_net_worth']) ?? true),
      objectHasCurrencySetting: Value(_asBool(attrs['object_has_currency_setting']) ?? true),
      currencyId: Value(_asString(attrs['currency_id'])),
      currencyCode: Value(currencyCode),
      currencyName: Value(_asString(attrs['currency_name']) ?? ''),
      currencySymbol: Value(currencySymbol),
      currencyDecimalPlaces: Value(decimalPlaces),
      primaryCurrencyId: Value(_asString(attrs['primary_currency_id'])),
      primaryCurrencyCode: Value(_asString(attrs['primary_currency_code'])),
      primaryCurrencySymbol: Value(_asString(attrs['primary_currency_symbol'])),
      primaryCurrencyDecimalPlaces: Value(primaryDecimalPlaces),
      currentBalanceMinor: Value(currentBalanceMinor),
      pcCurrentBalanceMinor: Value(pcCurrentBalanceMinor),
      openingBalanceMinor: Value(openingBalanceMinor),
      virtualBalanceMinor: Value(virtualBalanceMinor),
      creditCardType: Value(_asString(attrs['credit_card_type'])),
      liabilityType: Value(_asString(attrs['liability_type'])),
      liabilityDirection: Value(_asString(attrs['liability_direction'])),
      notes: Value(_asString(attrs['notes'])),
      lastActivity: Value(_asString(attrs['last_activity'])),
      updatedAt: Value(_asString(attrs['updated_at'])),
      syncedAt: Value(syncedAt),
    );
  }

  Future<Map<String, PreviousTxSnapshot>> _loadPreviousSnapshots(
    List<Transaction> pendingTxRows,
  ) async {
    final candidateIds = <String>[
      for (final tx in pendingTxRows)
        if (tx.syncState == SyncStates.pendingUpdate ||
            (tx.syncState == SyncStates.failed &&
                tx.remoteId != null &&
                tx.remoteId!.isNotEmpty))
          tx.localId,
    ];
    if (candidateIds.isEmpty) return const <String, PreviousTxSnapshot>{};

    final queueRows = await (_db.select(_db.syncQueue)
          ..where(
            (q) =>
                q.entityType.equals(SyncEntityTypes.transaction) &
                q.operation.equals(SyncStates.pendingUpdate) &
                q.status.isIn(const <String>[
                  SyncQueueStatus.pending,
                  SyncQueueStatus.inProgress,
                  SyncQueueStatus.failed,
                ]),
          )
          ..orderBy([(q) => OrderingTerm.desc(q.updatedAt)]))
        .get();

    final result = <String, PreviousTxSnapshot>{};
    for (final row in queueRows) {
      if (candidateIds.contains(row.entityLocalId) &&
          !result.containsKey(row.entityLocalId)) {
        final parsed = _parsePreviousSnapshot(row.payloadJson);
        if (parsed != null) {
          result[row.entityLocalId] = parsed;
        }
      }
      final prevMap = _parsePreviousSnapshotMap(row.payloadJson);
      for (final entry in prevMap.entries) {
        if (candidateIds.contains(entry.key) &&
            !result.containsKey(entry.key)) {
          result[entry.key] = entry.value;
        }
      }
    }
    return result;
  }

  static Map<String, PreviousTxSnapshot> _parsePreviousSnapshotMap(
    String payloadJson,
  ) {
    try {
      final decoded = jsonDecode(payloadJson);
      if (decoded is! Map<String, dynamic>) {
        return const <String, PreviousTxSnapshot>{};
      }
      final prevMap = decoded['_amberfly_prev_map'];
      if (prevMap is! Map<String, dynamic>) {
        return const <String, PreviousTxSnapshot>{};
      }
      final result = <String, PreviousTxSnapshot>{};
      for (final entry in prevMap.entries) {
        final val = entry.value;
        if (val is! Map<String, dynamic>) continue;
        final type = _asNonEmptyString(val['type']);
        final amountMinor = _asInt(val['amount_minor']);
        if (type == null || amountMinor == null) continue;
        result[entry.key] = (
          type: type,
          amountMinor: amountMinor,
          sourceId: _asNonEmptyString(val['source_id']),
          destinationId: _asNonEmptyString(val['destination_id']),
        );
      }
      return result;
    } on FormatException {
      return const <String, PreviousTxSnapshot>{};
    }
  }

  static PreviousTxSnapshot? _parsePreviousSnapshot(String payloadJson) {
    try {
      final decoded = jsonDecode(payloadJson);
      if (decoded is! Map<String, dynamic>) return null;
      final prev = decoded['_amberfly_prev'];
      if (prev is! Map<String, dynamic>) return null;
      final type = _asNonEmptyString(prev['type']);
      final amountMinor = _asInt(prev['amount_minor']);
      if (type == null || amountMinor == null) return null;
      return (
        type: type,
        amountMinor: amountMinor,
        sourceId: _asNonEmptyString(prev['source_id']),
        destinationId: _asNonEmptyString(prev['destination_id']),
      );
    } on FormatException {
      return null;
    }
  }

  static String? _asString(Object? value) {
    if (value == null) return null;
    if (value is String) return value;
    return value.toString();
  }

  static String? _asNonEmptyString(Object? value) {
    final s = _asString(value)?.trim();
    if (s == null || s.isEmpty) return null;
    return s;
  }

  static bool? _asBool(Object? value) {
    if (value is bool) return value;
    if (value is int) return value != 0;
    if (value is String) {
      final lower = value.toLowerCase();
      if (lower == 'true' || lower == '1') return true;
      if (lower == 'false' || lower == '0') return false;
    }
    return null;
  }

  static int? _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
