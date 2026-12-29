import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';

class GetTransactionByIdUseCase {
  const GetTransactionByIdUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<TransactionEntity>> call(String localId) {
    return _repository.getTransactionById(localId);
  }
}
