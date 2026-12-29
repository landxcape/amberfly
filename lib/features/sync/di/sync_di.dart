import 'package:amberfly/features/sync/data/data_sources/local_data_sources/sync_local_data_source.dart';
import 'package:amberfly/features/sync/data/data_sources/remote_data_sources/sync_remote_data_source.dart';
import 'package:amberfly/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:amberfly/features/sync/domain/repositories/sync_repository.dart';
import 'package:amberfly/features/sync/domain/usecases/accept_server_conflict_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/discard_queue_item_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/get_sync_queue_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/get_sync_status_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/retry_queue_item_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/run_sync_usecase.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:get_it/get_it.dart';

class SyncDI {
  static void init(GetIt sl) {
    sl.registerLazySingleton<SyncRemoteDataSource>(
      () => SyncRemoteDataSourceImpl(sl(), sl()),
    );
    sl.registerLazySingleton<SyncLocalDataSource>(
      () => SyncLocalDataSourceImpl(sl()),
    );

    sl.registerLazySingleton<SyncRepository>(
      () => SyncRepositoryImpl(
        sl(),
        sl(),
        sl(),
        sl(),
      ),
    );

    sl.registerLazySingleton<GetSyncStatusUseCase>(
      () => GetSyncStatusUseCase(sl()),
    );
    sl.registerLazySingleton<GetSyncQueueUseCase>(
      () => GetSyncQueueUseCase(sl()),
    );
    sl.registerLazySingleton<RunSyncUseCase>(
      () => RunSyncUseCase(sl()),
    );
    sl.registerLazySingleton<RetryQueueItemUseCase>(
      () => RetryQueueItemUseCase(sl()),
    );
    sl.registerLazySingleton<DiscardQueueItemUseCase>(
      () => DiscardQueueItemUseCase(sl()),
    );
    sl.registerLazySingleton<AcceptServerConflictUseCase>(
      () => AcceptServerConflictUseCase(sl()),
    );

    sl.registerFactory<SyncBloc>(
      () => SyncBloc(
        getSyncStatusUseCase: sl(),
        getSyncQueueUseCase: sl(),
        runSyncUseCase: sl(),
        retryQueueItemUseCase: sl(),
        discardQueueItemUseCase: sl(),
        acceptServerConflictUseCase: sl(),
        networkInfo: sl(),
      ),
    );
  }
}
