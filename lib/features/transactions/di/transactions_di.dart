import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transactions_local_data_source.dart';
import 'package:amberfly/features/transactions/data/data_sources/remote_data_sources/transactions_remote_data_source.dart';
import 'package:amberfly/features/transactions/data/repositories/transactions_repository_impl.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/create_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_editor_defaults_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_ledger_summary_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_prior_net_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transaction_by_id_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/update_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/record_detail_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_bloc.dart';
import 'package:get_it/get_it.dart';

class TransactionsDI {
  static void init(GetIt sl) {
    // --- Data Sources ---
    sl.registerLazySingleton<TransactionsRemoteDataSource>(
      () => TransactionsRemoteDataSourceImpl(
        sl(),
        sl(),
      ),
    );
    sl.registerLazySingleton<TransactionsLocalDataSource>(
      () => TransactionsLocalDataSourceImpl(
        sl(),
        sl(),
      ),
    );

    // --- Repositories ---
    sl.registerLazySingleton<TransactionsRepository>(
      () => TransactionsRepositoryImpl(
        sl(),
        sl(),
      ),
    );

    // --- Use Cases ---
    sl.registerLazySingleton<GetTransactionsUseCase>(
      () => GetTransactionsUseCase(sl()),
    );
    sl.registerLazySingleton<GetTransactionByIdUseCase>(
      () => GetTransactionByIdUseCase(sl()),
    );
    sl.registerLazySingleton<CreateTransactionUseCase>(
      () => CreateTransactionUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateTransactionUseCase>(
      () => UpdateTransactionUseCase(sl()),
    );
    sl.registerLazySingleton<DeleteTransactionUseCase>(
      () => DeleteTransactionUseCase(sl()),
    );
    sl.registerLazySingleton<RestoreTransactionUseCase>(
      () => RestoreTransactionUseCase(sl()),
    );
    sl.registerLazySingleton<GetEditorDefaultsUseCase>(
      () => GetEditorDefaultsUseCase(sl()),
    );
    sl.registerLazySingleton<GetLedgerSummaryUseCase>(
      () => GetLedgerSummaryUseCase(sl()),
    );
    sl.registerLazySingleton<GetPriorNetUseCase>(
      () => GetPriorNetUseCase(sl()),
    );

    // --- Blocs ---
    sl.registerFactory<TransactionsBloc>(
      () => TransactionsBloc(
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        restoreTransaction: sl(),
      ),
    );
    sl.registerFactory<RecordsBloc>(
      () => RecordsBloc(
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        transactionsRepository: sl(),
      ),
    );
    sl.registerFactory<SearchBloc>(
      () => SearchBloc(
        sl(),
        sl(),
        sl(),
        transactionsRepository: sl(),
      ),
    );
    sl.registerFactory<TransactionEditorBloc>(
      () => TransactionEditorBloc(sl()),
    );
    sl.registerFactory<RecordDetailBloc>(
      () => RecordDetailBloc(sl()),
    );
  }
}
