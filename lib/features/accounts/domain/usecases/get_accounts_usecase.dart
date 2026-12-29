import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/repositories/accounts_repository.dart';

class GetAccountsUseCase {
  const GetAccountsUseCase(this._repository);

  final AccountsRepository _repository;

  Future<Result<AccountsSummaryEntity>> call() => _repository.getAccounts();
}
