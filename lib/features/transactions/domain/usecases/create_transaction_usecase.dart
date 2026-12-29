import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';

class CreateTransactionUseCase {
  const CreateTransactionUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<TransactionEntity>> call(TransactionDraft draft) {
    return _repository.createTransaction(draft);
  }
}
