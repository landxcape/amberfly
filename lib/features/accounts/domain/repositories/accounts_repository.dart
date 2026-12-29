import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';

abstract interface class AccountsRepository {
  Future<Result<AccountsSummaryEntity>> getAccounts();
  Future<Result<AccountsSummaryEntity>> refreshAccounts();
  Future<Result<AccountTransactionsPage>> getAccountTransactions({
    required String accountId,
    bool sortAscending = false,
    int limit = 50,
    DateTime? cursorDate,
    String? cursorLocalId,
  });
  Stream<AccountsSummaryEntity> watchAccounts();
}
