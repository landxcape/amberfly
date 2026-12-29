import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'analysis_event.freezed.dart';

@freezed
sealed class AnalysisEvent with _$AnalysisEvent {
  const factory AnalysisEvent.started() = AnalysisStarted;
  const factory AnalysisEvent.periodShifted(int delta) = AnalysisPeriodShifted;
  const factory AnalysisEvent.periodSelected(DateTime date) = AnalysisPeriodSelected;
  const factory AnalysisEvent.modeChanged(PeriodMode mode) = AnalysisModeChanged;
  const factory AnalysisEvent.viewChanged(AnalysisViewMode view) = AnalysisViewChanged;
  const factory AnalysisEvent.refreshed() = AnalysisRefreshed;
}
