import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_local_data_source.dart';
import 'package:amberfly/features/backup/data/repositories/backup_repository_impl.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';
import 'package:amberfly/features/backup/domain/usecases/commit_csv_import_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/csv_import_config_usecases.dart';
import 'package:amberfly/features/backup/domain/usecases/export_csv_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/export_snapshot_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/get_backup_summary_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/preview_csv_import_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/restore_snapshot_usecase.dart';
import 'package:amberfly/features/backup/presentation/bloc/backup_bloc.dart';
import 'package:get_it/get_it.dart';

class BackupDI {
  static void init(GetIt sl) {
    sl.registerLazySingleton<BackupLocalDataSource>(
      () => BackupLocalDataSourceImpl(sl()),
    );

    sl.registerLazySingleton<BackupRepository>(
      () => BackupRepositoryImpl(sl()),
    );

    sl.registerLazySingleton<GetBackupSummaryUseCase>(
      () => GetBackupSummaryUseCase(sl()),
    );
    sl.registerLazySingleton<ExportCsvUseCase>(
      () => ExportCsvUseCase(sl()),
    );
    sl.registerLazySingleton<ExportSnapshotUseCase>(
      () => ExportSnapshotUseCase(sl()),
    );
    sl.registerLazySingleton<RestoreSnapshotUseCase>(
      () => RestoreSnapshotUseCase(sl()),
    );
    sl.registerLazySingleton<PreviewCsvImportUseCase>(
      () => PreviewCsvImportUseCase(sl()),
    );
    sl.registerLazySingleton<CommitCsvImportUseCase>(
      () => CommitCsvImportUseCase(sl()),
    );
    sl.registerLazySingleton<GetCsvImportConfigUseCase>(
      () => GetCsvImportConfigUseCase(sl()),
    );
    sl.registerLazySingleton<SaveCsvImportConfigUseCase>(
      () => SaveCsvImportConfigUseCase(sl()),
    );
    sl.registerLazySingleton<ResetCsvImportConfigUseCase>(
      () => ResetCsvImportConfigUseCase(sl()),
    );

    sl.registerFactory<BackupBloc>(
      () => BackupBloc(
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
      ),
    );
  }
}
