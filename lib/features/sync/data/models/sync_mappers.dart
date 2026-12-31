import 'dart:convert';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:drift/drift.dart';

part 'sync_mappers_entities.dart';
part 'sync_mappers_transaction_requests.dart';
part 'sync_mappers_transaction_responses.dart';

typedef RemoteTransactionIds = ({String remoteId, String? transactionJournalId});

class SyncMappers {
  const SyncMappers._();

  static int extractTotalPages(Map<String, dynamic> json) {
    final meta = json['meta'];
    if (meta is Map<String, dynamic>) {
      final pagination = meta['pagination'];
      if (pagination is Map<String, dynamic>) {
        return _asInt(pagination['total_pages']) ?? 1;
      }
    }
    return 1;
  }

  static List<Map<String, dynamic>> extractDataList(Map<String, dynamic> json) {
    final data = json['data'];
    if (data is! List) return const <Map<String, dynamic>>[];
    return data.whereType<Map<String, dynamic>>().toList();
  }

  static Map<String, dynamic>? extractDataObject(Map<String, dynamic> json) {
    final data = json['data'];
    return data is Map<String, dynamic> ? data : null;
  }

  /// Searches Firefly III transaction search response for an exact `external_id` match
  /// across every group's `attributes.transactions[]` splits.
  static RemoteTransactionIds? findMatchingRemoteTransaction(
    Map<String, dynamic> searchJson,
    String externalId,
  ) =>
      _findMatchingRemoteTransaction(searchJson, externalId);

  /// Extracts `(remoteId, transactionJournalId)` from a single Firefly III
  /// `TransactionSingle` response (`POST` or `PUT`).
  static RemoteTransactionIds? extractTransactionIds(
    Map<String, dynamic> responseJson, {
    String? preferredExternalId,
  }) =>
      _extractTransactionIds(
        responseJson,
        preferredExternalId: preferredExternalId,
      );

  static RemoteTransactionIds? extractRemoteIdsFromListItem(Map<String, dynamic> item) =>
      _extractRemoteIdsFromListItem(item);

  static String? extractFirstExternalIdFromListItem(Map<String, dynamic> item) =>
      _extractFirstExternalIdFromListItem(item);

  static Map<String, dynamic> buildTransactionCreateBody({
    required Transaction tx,
    required String externalId,
  }) =>
      _buildTransactionCreateBody(tx: tx, externalId: externalId);

  static Map<String, dynamic> buildTransactionUpdateBody({
    required Transaction tx,
    required String transactionJournalId,
    required String externalId,
  }) =>
      _buildTransactionUpdateBody(
        tx: tx,
        transactionJournalId: transactionJournalId,
        externalId: externalId,
      );

  /// Replaces only the matching split line inside a fetched Firefly III group
  /// while preserving all sibling splits intact (split-safe PUT).
  static Map<String, dynamic> buildSplitSafeTransactionUpdateBody({
    required Map<String, dynamic> existingGroupJson,
    required Transaction tx,
    required String transactionJournalId,
    required String externalId,
  }) =>
      _buildSplitSafeTransactionUpdateBody(
        existingGroupJson: existingGroupJson,
        tx: tx,
        transactionJournalId: transactionJournalId,
        externalId: externalId,
      );

  static String formatLocalIsoWithOffset(DateTime dt) => _formatLocalIsoWithOffset(dt);

  static String resolveSplitGroupTitle(
    Map<String, dynamic> container,
    List<Map<String, dynamic>> splits,
  ) =>
      _resolveSplitGroupTitle(container, splits);

  static Map<String, dynamic> sanitizeSplitPayloadMap(
    Map<String, dynamic> raw, {
    bool stripReconciledForbidden = false,
  }) =>
      _sanitizeSplitPayloadMap(
        raw,
        stripReconciledForbidden: stripReconciledForbidden,
      );

  static Map<String, dynamic> buildCategoryCreateBody(String payloadJson) =>
      _buildCategoryCreateBody(payloadJson);

  static Map<String, dynamic> buildCategoryUpdateBody(String payloadJson) =>
      _buildCategoryUpdateBody(payloadJson);

  static CurrenciesCompanion? mapCurrency(Map<String, dynamic> item) => _mapCurrency(item);

  static AccountsCompanion? mapAccount(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapAccount(item, syncedAt);

  static CategoriesCompanion? mapCategory(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapCategory(item, syncedAt);

  static BudgetsCompanion? mapBudget(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapBudget(item, syncedAt);

  static BudgetLimitsCompanion? mapBudgetLimit(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapBudgetLimit(item, syncedAt);

  static BillsCompanion? mapBill(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapBill(item, syncedAt);

  static PiggyBanksCompanion? mapPiggyBank(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapPiggyBank(item, syncedAt);

  static TagsCompanion? mapTag(Map<String, dynamic> item, DateTime syncedAt) =>
      _mapTag(item, syncedAt);

  /// Extracts rule-hydrated fields from a single split map returned by Firefly III.
  /// Only sets fields present in the JSON map so partial responses never clear local columns.
  static TransactionsCompanion mapHydratedSplitFields(Map<String, dynamic> split) =>
      _mapHydratedSplitFields(split);

  /// Extracts `(remoteId, transactionJournalId, hydratedFields)` for the matching split
  /// inside a `POST` / `PUT` response object (`data: {id, attributes: {transactions: [...]}}`).
  static ({String remoteId, String? transactionJournalId, TransactionsCompanion hydratedFields})?
      extractHydratedTransaction(
    Map<String, dynamic> responseJson, {
    String? preferredExternalId,
  }) =>
          _extractHydratedTransaction(
            responseJson,
            preferredExternalId: preferredExternalId,
          );

  /// Extracts per-split `(transactionJournalId, hydratedFields)` keyed by `external_id`
  /// from a Firefly III transaction group object or `{data: {...}}` response.
  static ({
    String remoteId,
    Map<String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})> byExternalId,
    String? primaryJournalId,
  })? extractHydratedSplitsByExternalId(Map<String, dynamic> itemOrResponse) =>
      _extractHydratedSplitsByExternalId(itemOrResponse);

  /// Finds the matching remote transaction item in a Firefly III search response
  /// for the given `external_id`.
  static Map<String, dynamic>? findMatchingRemoteItem(
    Map<String, dynamic> searchJson,
    String externalId,
  ) =>
      _findMatchingRemoteItem(searchJson, externalId);

  static TransactionsCompanion? mapRemoteTransaction(
    Map<String, dynamic> item, {
    required DateTime now,
    String? existingLocalId,
    DateTime? existingCreatedAt,
  }) =>
      _mapRemoteTransaction(
        item,
        now: now,
        existingLocalId: existingLocalId,
        existingCreatedAt: existingCreatedAt,
      );

  /// Maps every split line inside a Firefly III transaction group keyed by
  /// `transaction_journal_id` (so multi-split receipts never lose lines 2..N).
  static List<TransactionsCompanion> mapRemoteTransactionSplits(
    Map<String, dynamic> item, {
    required DateTime now,
    Map<String, ({String localId, DateTime createdAt})>
        existingLocalIdByJournal =
        const <String, ({String localId, DateTime createdAt})>{},
    Map<String, ({String localId, DateTime createdAt})>
        existingLocalIdByExternal =
        const <String, ({String localId, DateTime createdAt})>{},
  }) =>
      _mapRemoteTransactionSplits(
        item,
        now: now,
        existingLocalIdByJournal: existingLocalIdByJournal,
        existingLocalIdByExternal: existingLocalIdByExternal,
      );

  /// Extracts `(remoteId, transactionJournalId, externalId)` for every split in a group.
  static Map<String, RemoteTransactionIds> extractAllTransactionIdsByExternalId(
    Map<String, dynamic> responseJson,
  ) =>
      _extractAllTransactionIdsByExternalId(responseJson);

  static JournalLinksCompanion? mapJournalLink(
    Map<String, dynamic> item,
    DateTime syncedAt, {
    Map<String, ({String name, String inward, String outward})> linkTypesById =
        const <String, ({String name, String inward, String outward})>{},
  }) =>
      _mapJournalLink(item, syncedAt, linkTypesById: linkTypesById);

  static AttachmentsCompanion? mapRemoteAttachment(
    Map<String, dynamic> item,
    DateTime syncedAt,
  ) =>
      _mapRemoteAttachment(item, syncedAt);

  static SyncQueueItemEntity mapQueueRow(SyncQueueData row) {
    final decoded = decodePayload(row.payloadJson);
    String? firstSplitDescription;
    final rawTransactions = decoded['transactions'];
    if (rawTransactions is List &&
        rawTransactions.isNotEmpty &&
        rawTransactions.first is Map<String, dynamic>) {
      firstSplitDescription = _asString(
        (rawTransactions.first as Map<String, dynamic>)['description'],
      );
    }
    final summary = _asString(decoded['description']) ??
        firstSplitDescription ??
        _asString(decoded['group_title']) ??
        _asString(decoded['name']) ??
        _asString(decoded['filename']) ??
        _asString(decoded['title']);

    return SyncQueueItemEntity(
      id: row.id,
      entityType: row.entityType,
      entityLocalId: row.entityLocalId,
      operation: row.operation,
      status: row.status,
      attempts: row.attempts,
      lastError: row.lastError,
      lastStatusCode: row.lastStatusCode,
      externalId: row.externalId,
      remoteId: row.remoteId,
      transactionJournalId: row.transactionJournalId,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      summary: summary,
    );
  }

  static Map<String, dynamic> decodePayload(String raw) {
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : const <String, dynamic>{};
    } on FormatException {
      return const <String, dynamic>{};
    }
  }

  static List<String> decodeTags(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const <String>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).where((e) => e.isNotEmpty).toList();
      }
      return const <String>[];
    } on FormatException {
      return const <String>[];
    }
  }
}

String? _asString(dynamic value) {
  if (value == null) return null;
  if (value is String) return value;
  return value.toString();
}

int? _asInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value.trim());
  return null;
}

bool? _asBool(dynamic value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final lower = value.toLowerCase();
    if (lower == 'true' || lower == '1') return true;
    if (lower == 'false' || lower == '0') return false;
  }
  return null;
}

int? _parseMinor(dynamic value, int decimalPlaces) {
  final str = _asString(value);
  if (str == null) return null;
  return MoneyUtils.parseToMinor(str, decimalPlaces: decimalPlaces);
}

DateTime? _parseDate(dynamic value) {
  final str = _asString(value);
  if (str == null || str.isEmpty) return null;
  return DateTime.tryParse(str);
}

// Stores Firefly budget-limit dates as UTC midnight calendar dates so
// non-UTC offsets (e.g. 23:59:59+00:00) never shift across month boundaries.
DateTime? _parseUtcDateOnly(dynamic value) {
  final str = _asString(value)?.trim();
  if (str == null || str.isEmpty) return null;
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})').firstMatch(str);
  if (match != null) {
    final y = int.parse(match.group(1)!);
    final m = int.parse(match.group(2)!);
    final d = int.parse(match.group(3)!);
    final dt = DateTime.utc(y, m, d);
    if (dt.year == y && dt.month == m && dt.day == d) return dt;
  }
  final parsed = DateTime.tryParse(str);
  if (parsed == null) return null;
  final utc = parsed.toUtc();
  return DateTime.utc(utc.year, utc.month, utc.day);
}
