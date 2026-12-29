import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:fpdart/fpdart.dart';

class DeleteTransactionUseCase {
  const DeleteTransactionUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<Unit>> call(String localId) {
    return _repository.deleteTransaction(localId);
  }
}
