import 'package:amberfly/features/connection/data/data_sources/local_data_sources/connection_local_data_source.dart';
import 'package:amberfly/features/connection/data/data_sources/remote_data_sources/connection_remote_data_source.dart';
import 'package:amberfly/features/connection/data/repositories/connection_repository_impl.dart';
import 'package:amberfly/features/connection/domain/repositories/connection_repository.dart';
import 'package:amberfly/features/connection/domain/usecases/disconnect_connection_usecase.dart';
import 'package:amberfly/features/connection/domain/usecases/get_connection_usecase.dart';
import 'package:amberfly/features/connection/domain/usecases/probe_and_save_connection_usecase.dart';
import 'package:amberfly/features/connection/presentation/bloc/connection_bloc.dart';
import 'package:get_it/get_it.dart';

class ConnectionDI {
  static void init(GetIt sl) {
    // Data Sources
    sl.registerLazySingleton<ConnectionRemoteDataSource>(
      () => ConnectionRemoteDataSourceImpl(
        sl(),
      ),
    );
    sl.registerLazySingleton<ConnectionLocalDataSource>(
      () => ConnectionLocalDataSourceImpl(
        sl(),
        sl(),
      ),
    );

    // Repositories
    sl.registerLazySingleton<ConnectionRepository>(
      () => ConnectionRepositoryImpl(
        sl(),
        sl(),
      ),
    );

    // Use Cases
    sl.registerLazySingleton<GetConnectionUseCase>(
      () => GetConnectionUseCase(sl()),
    );
    sl.registerLazySingleton<ProbeAndSaveConnectionUseCase>(
      () => ProbeAndSaveConnectionUseCase(sl()),
    );
    sl.registerLazySingleton<DisconnectConnectionUseCase>(
      () => DisconnectConnectionUseCase(sl()),
    );

    // Blocs
    sl.registerFactory<ConnectionBloc>(
      () => ConnectionBloc(
        sl(),
        sl(),
        sl(),
      ),
    );
  }
}
