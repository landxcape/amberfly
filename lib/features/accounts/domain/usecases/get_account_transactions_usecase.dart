import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:amberfly/features/accounts/domain/repositories/accounts_repository.dart';

class GetAccountTransactionsUseCase {
  const GetAccountTransactionsUseCase(this._repository);

  final AccountsRepository _repository;

  Future<Result<AccountTransactionsPage>> call({
    required String accountId,
    bool sortAscending = false,
    int limit = 50,
    DateTime? cursorDate,
    String? cursorLocalId,
  }) {
    return _repository.getAccountTransactions(
      accountId: accountId,
      sortAscending: sortAscending,
      limit: limit,
      cursorDate: cursorDate,
      cursorLocalId: cursorLocalId,
    );
  }
}
