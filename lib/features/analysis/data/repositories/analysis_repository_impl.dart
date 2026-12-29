import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/domain/repositories/analysis_repository.dart';

class AnalysisRepositoryImpl implements AnalysisRepository {
  const AnalysisRepositoryImpl(this._localDataSource);

  final AnalysisLocalDataSource _localDataSource;

  @override
  Future<Result<AnalysisSnapshot>> getSnapshot({required PeriodRange range}) {
    return ErrorHandler.guard(() => _localDataSource.getSnapshot(range: range));
  }
}
