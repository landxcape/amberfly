import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/domain/repositories/analysis_repository.dart';

class GetAnalysisSnapshotUseCase {
  const GetAnalysisSnapshotUseCase(this._repository);

  final AnalysisRepository _repository;

  Future<Result<AnalysisSnapshot>> call({required PeriodRange range}) {
    return _repository.getSnapshot(range: range);
  }
}
