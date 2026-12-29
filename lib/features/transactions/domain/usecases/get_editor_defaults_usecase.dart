import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';

class GetEditorDefaultsUseCase {
  const GetEditorDefaultsUseCase(this._repository);

  final TransactionsRepository _repository;

  Future<Result<EditorDefaults>> call() {
    return _repository.getEditorDefaults();
  }
}
