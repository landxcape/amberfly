import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/repositories/accounts_repository.dart';

class WatchAccountsUseCase {
  const WatchAccountsUseCase(this._repository);

  final AccountsRepository _repository;

  Stream<AccountsSummaryEntity> call() => _repository.watchAccounts();
}
