import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'analysis_state.freezed.dart';

@freezed
sealed class AnalysisState with _$AnalysisState {
  const factory AnalysisState.initial() = AnalysisInitial;
  const factory AnalysisState.loading() = AnalysisLoading;
  const factory AnalysisState.loaded({
    required AnalysisSnapshot snapshot,
    required PeriodRange range,
    @Default(AnalysisViewMode.expenseOverview) AnalysisViewMode viewMode,
    @Default(false) bool isRefreshing,
    String? errorMessage,
  }) = AnalysisLoaded;
  const factory AnalysisState.error(AppError error) = AnalysisError;
}
