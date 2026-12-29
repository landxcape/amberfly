import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';

class GetTransactionsUseCase {
  const GetTransactionsUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<List<TransactionEntity>>> call({TransactionFilter? filter}) {
    return _repository.getTransactions(filter: filter);
  }
}
