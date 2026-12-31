import 'dart:math' as math;

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:drift/drift.dart';

part 'sync_local_entities_mixin.dart';
part 'sync_local_queue_mixin.dart';
part 'sync_local_transactions_mixin.dart';

abstract interface class SyncLocalDataSource {
  Future<List<SyncQueueData>> getAllQueueItems();

  Future<List<SyncQueueData>> getPendingQueueItems({DateTime? now});

  Future<SyncQueueData?> getQueueItemById(String id);

  Future<({int pending, int failed, int creates, int updates, int deletes})> getSyncCounts();

  Future<void> markQueueInProgress(String id);

  Future<void> markQueueCompleted(
    String id, {
    String? remoteId,
    String? transactionJournalId,
  });

  Future<void> markQueuePendingFailure(
    String id, {
    required int attempts,
    required String error,
    int? statusCode,
    DateTime? now,
  });

  Future<void> markQueueFailed(
    String id, {
    required int attempts,
    required String error,
    int? statusCode,
  });

  Future<void> resetQueueItemToPending(String id);

  Future<void> discardQueueItem(String id);

  Future<Transaction?> getTransactionByLocalId(String localId);

  Future<Transaction?> findTransactionByRemoteOrExternal({
    String? remoteId,
    String? externalId,
    String? transactionJournalId,
  });

  Future<void> markTransactionSynced({
    required String localId,
    required String remoteId,
    String? transactionJournalId,
    TransactionsCompanion? hydratedFields,
  });

  Future<void> completeTransactionSync({
    required String queueItemId,
    required String localId,
    required String remoteId,
    String? transactionJournalId,
    TransactionsCompanion? hydratedFields,
  });

  Future<void> completeSplitTransactionSync({
    required String queueItemId,
    required String remoteId,
    required Map<String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})> byExternalId,
    String? primaryJournalId,
  });

  Future<void> completeSplitTransactionUpdate({
    required String queueItemId,
    required String remoteId,
    required Map<String, ({String? transactionJournalId, TransactionsCompanion? hydratedFields})> byExternalId,
    required List<String> removedLocalIds,
    String? primaryJournalId,
  });

  Future<void> markTransactionFailed({
    required String localId,
    required String error,
  });

  Future<void> acceptServerTransaction({
    required String queueItemId,
    required String localId,
    required TransactionsCompanion serverRow,
  });

  Future<void> acceptServerDeletedTransaction({
    required String queueItemId,
    required String localId,
  });

  Future<void> hardDeleteTransaction(String localId);

  Future<void> upsertRemoteTransaction(TransactionsCompanion row);

  Future<void> upsertRemoteTransactions(List<TransactionsCompanion> rows);

  Future<void> upsertCurrencies(List<CurrenciesCompanion> rows);

  Future<void> upsertAccounts(List<AccountsCompanion> rows);

  Future<void> upsertCategories(List<CategoriesCompanion> rows);

  Future<void> upsertBudgets(List<BudgetsCompanion> rows);

  Future<void> pruneAccountsNotIn(Set<String> remoteIds);

  Future<void> pruneCategoriesNotIn(Set<String> remoteIds);

  Future<void> pruneSyncedTransactionsNotIn(
    Set<String> remoteIds, {
    Set<String> journalIds = const <String>{},
    Set<String> protectedRemoteIds = const <String>{},
  });

  Future<void> pruneBudgetsNotIn(Set<String> remoteIds);

  Future<void> upsertBudgetLimits(List<BudgetLimitsCompanion> rows);

  Future<void> pruneBudgetLimitsInRangeNotIn({
    required DateTime start,
    required DateTime endExclusive,
    required Set<String> remoteIds,
  });

  Future<void> upsertBills(List<BillsCompanion> rows);

  Future<void> pruneBillsNotIn(Set<String> remoteIds);

  Future<void> upsertPiggyBanks(List<PiggyBanksCompanion> rows);

  Future<void> prunePiggyBanksNotIn(Set<String> remoteIds);

  Future<void> upsertTags(List<TagsCompanion> rows);

  Future<void> pruneTagsNotIn(Set<String> remoteIds);

  Future<void> upsertJournalLinks(List<JournalLinksCompanion> rows);

  Future<void> pruneJournalLinksNotIn(Set<String> remoteIds);

  Future<void> upsertRemoteAttachments(List<AttachmentsCompanion> rows);

  Future<void> pruneSyncedAttachmentsNotIn(
    Set<String> remoteIds, {
    Set<String> protectedRemoteIds = const <String>{},
  });

  Future<Attachment?> getAttachmentByLocalId(String localId);

  Future<void> markAttachmentRemoteCreated({
    required String queueItemId,
    required String localId,
    required String remoteId,
    String? downloadUrl,
  });

  Future<void> updateAttachmentAttachableId({
    required String localId,
    required String attachableId,
  });

  Future<void> completeAttachmentSync({
    required String queueItemId,
    required String localId,
    required String remoteId,
    String? downloadUrl,
  });

  Future<void> markAttachmentFailed({
    required String localId,
    required String error,
  });

  Future<void> hardDeleteAttachment(String localId);

  Future<void> replaceTempCategory({
    required String tempLocalId,
    required CategoriesCompanion remoteRow,
  });

  Future<void> completeCategorySync({
    required String queueItemId,
    required String tempLocalId,
    required CategoriesCompanion remoteRow,
  });

  Future<String?> getSetting(String key);

  Future<void> setSetting(String key, String value);
}

class SyncLocalDataSourceImpl
    with
        _SyncLocalQueueMixin,
        _SyncLocalTransactionsMixin,
        _SyncLocalEntitiesMixin
    implements SyncLocalDataSource {
  const SyncLocalDataSourceImpl(this._db);

  @override
  final AppDatabase _db;
}
