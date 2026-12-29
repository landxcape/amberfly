import 'dart:io';

import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transactions_local_data_source.dart';
import 'package:amberfly/features/transactions/data/data_sources/remote_data_sources/transactions_remote_data_source.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_extras.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:repository_kit/repository_kit.dart';

class TransactionsRepositoryImpl
    with RKitRepository<List<TransactionEntity>, List<TransactionEntity>>
    implements TransactionsRepository {
  TransactionsRepositoryImpl(
    this._localDataSource,
    this._remoteDataSource,
  );

  final TransactionsLocalDataSource _localDataSource;
  final TransactionsRemoteDataSource _remoteDataSource;

  @override
  RKitCachePolicy get cachePolicy => RKitCachePolicy.never;

  @override
  Future<List<TransactionEntity>?> load() => _localDataSource.getTransactions();

  @override
  Future<List<TransactionEntity>> fetch() => _localDataSource.getTransactions();

  @override
  Future<List<TransactionEntity>> persist(List<TransactionEntity> response) async => response;

  @override
  Future<Result<List<TransactionEntity>>> getTransactions({
    TransactionFilter? filter,
  }) {
    return ErrorHandler.guard(
      () => _localDataSource.getTransactions(filter: filter),
    );
  }

  @override
  Future<Result<TransactionEntity>> getTransactionById(String localId) async {
    final result = await ErrorHandler.guard(
      () => _localDataSource.getTransactionById(localId),
    );
    return result.flatMap((entity) {
      if (entity == null) {
        return const Left(AppError.notFound('Transaction not found.'));
      }
      return Right(entity);
    });
  }

  @override
  Future<Result<TransactionEntity>> createTransaction(TransactionDraft draft) {
    return ErrorHandler.guard(
      () => _localDataSource.createTransaction(draft),
    );
  }

  @override
  Future<Result<List<TransactionEntity>>> createSplitWithdrawal(
    List<TransactionDraft> drafts,
  ) {
    return ErrorHandler.guard(
      () => _localDataSource.createSplitWithdrawal(drafts),
    );
  }

  @override
  Future<Result<List<TransactionEntity>>> getSplitGroupByRemoteId(
    String remoteId,
  ) {
    return ErrorHandler.guard(
      () => _localDataSource.getSplitGroupByRemoteId(remoteId),
    );
  }

  @override
  Future<Result<List<TransactionEntity>>> updateSplitWithdrawal({
    required String remoteId,
    required List<({String? localId, TransactionDraft draft})> lines,
  }) {
    return ErrorHandler.guard(
      () => _localDataSource.updateSplitWithdrawal(
        remoteId: remoteId,
        lines: lines,
      ),
    );
  }

  @override
  Future<Result<TransactionEntity>> updateTransaction({
    required String localId,
    required TransactionDraft draft,
  }) {
    return ErrorHandler.guard(
      () => _localDataSource.updateTransaction(
        localId: localId,
        draft: draft,
      ),
    );
  }

  @override
  Future<Result<Unit>> deleteTransaction(String localId) {
    return ErrorHandler.guard(() async {
      await _localDataSource.deleteTransaction(localId);
      return unit;
    });
  }

  @override
  Future<Result<Unit>> restoreTransaction(String localId) {
    return ErrorHandler.guard(() async {
      await _localDataSource.restoreTransaction(localId);
      return unit;
    });
  }

  @override
  Future<Result<EditorDefaults>> getEditorDefaults() {
    return ErrorHandler.guard(_localDataSource.getEditorDefaults);
  }

  @override
  Future<Result<List<EditorBudgetOption>>> getBudgets() {
    return ErrorHandler.guard(_localDataSource.getBudgets);
  }

  @override
  Future<Result<List<String>>> getTags() {
    return ErrorHandler.guard(_localDataSource.getTags);
  }

  @override
  Future<Result<RecordExtras>> getRecordExtras(String journalId) {
    return ErrorHandler.guard(
      () => _localDataSource.getRecordExtras(journalId),
    );
  }

  @override
  Future<Result<AttachmentItem>> queueAttachmentUpload({
    required String journalId,
    required String sourceFilePath,
    required String filename,
    String? title,
  }) {
    return ErrorHandler.guard(
      () => _localDataSource.queueAttachmentUpload(
        journalId: journalId,
        sourceFilePath: sourceFilePath,
        filename: filename,
        title: title,
      ),
    );
  }

  @override
  Future<Result<String>> resolveAttachmentFilePath(AttachmentItem item) {
    return ErrorHandler.guard(() async {
      final existingPath = item.localPath;
      if (existingPath != null && existingPath.trim().isNotEmpty) {
        if (await File(existingPath).exists()) {
          return existingPath;
        }
      }
      final remoteId = item.remoteId?.trim();
      if (remoteId == null || remoteId.isEmpty) {
        throw const AppError.notFound('Attachment file is not available locally.');
      }
      final bytes = await _remoteDataSource.downloadAttachment(remoteId);
      if (bytes.isEmpty) {
        throw const AppError.notFound('Downloaded attachment was empty.');
      }
      final docsDir = await getApplicationDocumentsDirectory();
      final targetDir = Directory(p.join(docsDir.path, 'attachments'));
      if (!await targetDir.exists()) {
        await targetDir.create(recursive: true);
      }
      final safeName = item.filename.replaceAll(RegExp(r'[^\w.\-+]'), '_');
      final targetPath = p.join(targetDir.path, '${remoteId}_$safeName');
      await File(targetPath).writeAsBytes(bytes, flush: true);
      await _localDataSource.saveAttachmentLocalPath(
        localId: item.localId,
        localPath: targetPath,
      );
      return targetPath;
    });
  }

  @override
  Future<Result<Unit>> deleteAttachment(String localId) {
    return ErrorHandler.guard(() async {
      await _localDataSource.deleteAttachment(localId);
      return unit;
    });
  }

  @override
  Future<Result<LedgerSummary>> getLedgerSummary() {
    return ErrorHandler.guard(_localDataSource.getLedgerSummary);
  }

  @override
  Future<Result<int>> getPriorNetMinor(DateTime beforeDate) {
    return ErrorHandler.guard(() => _localDataSource.getPriorNetMinor(beforeDate));
  }

  @override
  Future<Result<bool>> getHideBalances() {
    return ErrorHandler.guard(_localDataSource.getHideBalances);
  }

  @override
  Future<Result<Unit>> setHideBalances(bool value) {
    return ErrorHandler.guard(() async {
      await _localDataSource.setHideBalances(value);
      return unit;
    });
  }

  @override
  Future<Result<({PeriodMode mode, bool showTotal, bool carryOver})>>
      getRecordsDisplayPrefs() {
    return ErrorHandler.guard(_localDataSource.getRecordsDisplayPrefs);
  }

  @override
  Future<Result<Unit>> setRecordsDisplayPrefs({
    required PeriodMode mode,
    required bool showTotal,
    required bool carryOver,
  }) {
    return ErrorHandler.guard(() async {
      await _localDataSource.setRecordsDisplayPrefs(
        mode: mode,
        showTotal: showTotal,
        carryOver: carryOver,
      );
      return unit;
    });
  }
}
