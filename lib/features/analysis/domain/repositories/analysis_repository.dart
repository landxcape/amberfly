import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';

abstract interface class AnalysisRepository {
  Future<Result<AnalysisSnapshot>> getSnapshot({required PeriodRange range});
}
