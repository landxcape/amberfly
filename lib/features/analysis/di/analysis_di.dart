import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/data/repositories/analysis_repository_impl.dart';
import 'package:amberfly/features/analysis/domain/repositories/analysis_repository.dart';
import 'package:amberfly/features/analysis/domain/usecases/get_analysis_snapshot_usecase.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:get_it/get_it.dart';

class AnalysisDI {
  static void init(GetIt sl) {
    sl.registerLazySingleton<AnalysisLocalDataSource>(
      () => AnalysisLocalDataSourceImpl(sl()),
    );

    sl.registerLazySingleton<AnalysisRepository>(
      () => AnalysisRepositoryImpl(sl()),
    );

    sl.registerLazySingleton<GetAnalysisSnapshotUseCase>(
      () => GetAnalysisSnapshotUseCase(sl()),
    );

    sl.registerFactory<AnalysisBloc>(
      () => AnalysisBloc(sl()),
    );
  }
}
