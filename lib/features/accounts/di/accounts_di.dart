import 'package:amberfly/features/accounts/data/data_sources/local_data_sources/accounts_local_data_source.dart';
import 'package:amberfly/features/accounts/data/data_sources/remote_data_sources/accounts_remote_data_source.dart';
import 'package:amberfly/features/accounts/data/repositories/accounts_repository_impl.dart';
import 'package:amberfly/features/accounts/domain/repositories/accounts_repository.dart';
import 'package:amberfly/features/accounts/domain/usecases/get_account_transactions_usecase.dart';
import 'package:amberfly/features/accounts/domain/usecases/get_accounts_usecase.dart';
import 'package:amberfly/features/accounts/domain/usecases/refresh_accounts_usecase.dart';
import 'package:amberfly/features/accounts/domain/usecases/watch_accounts_usecase.dart';
import 'package:amberfly/features/accounts/presentation/bloc/account_details_bloc.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_bloc.dart';
import 'package:get_it/get_it.dart';

class AccountsDI {
  static void init(GetIt sl) {
    sl.registerLazySingleton<AccountsRemoteDataSource>(
      () => AccountsRemoteDataSourceImpl(
        sl(),
      ),
    );
    sl.registerLazySingleton<AccountsLocalDataSource>(
      () => AccountsLocalDataSourceImpl(
        sl(),
      ),
    );

    sl.registerLazySingleton<AccountsRepository>(
      () => AccountsRepositoryImpl(
        sl(),
        sl(),
        sl(),
      ),
    );

    sl.registerLazySingleton<GetAccountTransactionsUseCase>(
      () => GetAccountTransactionsUseCase(sl()),
    );
    sl.registerLazySingleton<GetAccountsUseCase>(
      () => GetAccountsUseCase(sl()),
    );
    sl.registerLazySingleton<RefreshAccountsUseCase>(
      () => RefreshAccountsUseCase(sl()),
    );
    sl.registerLazySingleton<WatchAccountsUseCase>(
      () => WatchAccountsUseCase(sl()),
    );

    sl.registerFactory(
      () => AccountsBloc(
        sl(),
        sl(),
      ),
    );
    sl.registerFactory(
      () => AccountDetailsBloc(
        sl(),
        sl(),
      ),
    );
  }
}
