import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';

class GetPriorNetUseCase {
  const GetPriorNetUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<int>> call(DateTime beforeDate) {
    return _repository.getPriorNetMinor(beforeDate);
  }
}
