import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_extras.dart';
import 'package:fpdart/fpdart.dart';

abstract class TransactionsRepository {
  Future<Result<List<TransactionEntity>>> getTransactions({
    TransactionFilter? filter,
  });

  Future<Result<TransactionEntity>> getTransactionById(String localId);

  Future<Result<TransactionEntity>> createTransaction(TransactionDraft draft);

  Future<Result<List<TransactionEntity>>> createSplitWithdrawal(
    List<TransactionDraft> drafts,
  );

  Future<Result<List<TransactionEntity>>> getSplitGroupByRemoteId(
    String remoteId,
  );

  Future<Result<List<TransactionEntity>>> updateSplitWithdrawal({
    required String remoteId,
    required List<({String? localId, TransactionDraft draft})> lines,
  });

  Future<Result<TransactionEntity>> updateTransaction({
    required String localId,
    required TransactionDraft draft,
  });

  Future<Result<Unit>> deleteTransaction(String localId);

  Future<Result<Unit>> restoreTransaction(String localId);

  Future<Result<EditorDefaults>> getEditorDefaults();

  Future<Result<List<EditorBudgetOption>>> getBudgets();

  Future<Result<List<String>>> getTags();

  Future<Result<RecordExtras>> getRecordExtras(String journalId);

  Future<Result<AttachmentItem>> queueAttachmentUpload({
    required String journalId,
    required String sourceFilePath,
    required String filename,
    String? title,
  });

  Future<Result<String>> resolveAttachmentFilePath(AttachmentItem item);

  Future<Result<Unit>> deleteAttachment(String localId);

  Future<Result<LedgerSummary>> getLedgerSummary();

  Future<Result<int>> getPriorNetMinor(DateTime beforeDate);

  Future<Result<bool>> getHideBalances();

  Future<Result<Unit>> setHideBalances(bool value);

  Future<Result<({PeriodMode mode, bool showTotal, bool carryOver})>>
      getRecordsDisplayPrefs();

  Future<Result<Unit>> setRecordsDisplayPrefs({
    required PeriodMode mode,
    required bool showTotal,
    required bool carryOver,
  });
}
