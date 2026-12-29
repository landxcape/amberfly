import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/accounts/data/data_sources/local_data_sources/accounts_local_data_source.dart';
import 'package:amberfly/features/accounts/data/data_sources/remote_data_sources/accounts_remote_data_source.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:amberfly/features/accounts/domain/repositories/accounts_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repository_kit/repository_kit.dart';

class AccountsRepositoryImpl
    with RKitRepository<AccountsSummaryEntity, List<Map<String, dynamic>>>
    implements AccountsRepository {
  AccountsRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  final AccountsRemoteDataSource _remoteDataSource;
  final AccountsLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<AccountsSummaryEntity?> load() async {
    final hasAny = await _localDataSource.hasLocalAccounts();
    if (!hasAny) return null;
    return _localDataSource.getAccountsSummary();
  }

  @override
  Future<List<Map<String, dynamic>>> fetch() => _remoteDataSource.fetchAllAccounts();

  @override
  Future<AccountsSummaryEntity> persist(List<Map<String, dynamic>> response) {
    return _localDataSource.upsertRemoteAccounts(response);
  }

  @override
  Future<Result<AccountsSummaryEntity>> getAccounts() {
    return ErrorHandler.guard(() => _localDataSource.getAccountsSummary());
  }

  @override
  Future<Result<AccountsSummaryEntity>> refreshAccounts() async {
    final connected = await _networkInfo.isConnected;
    if (!connected) {
      return const Left(AppError.network('No internet connection. Showing cached accounts.'));
    }
    return ErrorHandler.guard(() async {
      final items = await _remoteDataSource.fetchAllAccounts();
      return _localDataSource.upsertRemoteAccounts(items);
    });
  }

  @override
  Future<Result<AccountTransactionsPage>> getAccountTransactions({
    required String accountId,
    bool sortAscending = false,
    int limit = 50,
    DateTime? cursorDate,
    String? cursorLocalId,
  }) {
    return ErrorHandler.guard(
      () => _localDataSource.getAccountTransactions(
        accountId: accountId,
        sortAscending: sortAscending,
        limit: limit,
        cursorDate: cursorDate,
        cursorLocalId: cursorLocalId,
      ),
    );
  }

  @override
  Stream<AccountsSummaryEntity> watchAccounts() => _localDataSource.watchAccountsSummary();
}
