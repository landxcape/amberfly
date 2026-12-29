import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';

class UpdateTransactionUseCase {
  const UpdateTransactionUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<TransactionEntity>> call({
    required String localId,
    required TransactionDraft draft,
  }) {
    return _repository.updateTransaction(localId: localId, draft: draft);
  }
}
