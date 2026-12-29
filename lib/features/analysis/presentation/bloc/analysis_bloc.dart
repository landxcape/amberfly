import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/domain/usecases/get_analysis_snapshot_usecase.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_event.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnalysisBloc extends Bloc<AnalysisEvent, AnalysisState> {
  AnalysisBloc(
    this._getSnapshot, {
    DateTime Function()? nowProvider,
  })  : _nowProvider = nowProvider ?? DateTime.now,
        super(const AnalysisState.initial()) {
    on<AnalysisStarted>(_onStarted);
    on<AnalysisPeriodShifted>(_onPeriodShifted);
    on<AnalysisPeriodSelected>(_onPeriodSelected);
    on<AnalysisModeChanged>(_onModeChanged);
    on<AnalysisViewChanged>(_onViewChanged);
    on<AnalysisRefreshed>(_onRefreshed);
  }

  final GetAnalysisSnapshotUseCase _getSnapshot;
  final DateTime Function() _nowProvider;
  int _requestSeq = 0;

  Future<void> _onStarted(
    AnalysisStarted event,
    Emitter<AnalysisState> emit,
  ) async {
    final seq = ++_requestSeq;
    emit(const AnalysisState.loading());
    final range = PeriodRange.forMode(PeriodMode.monthly, _nowProvider());
    final result = await _getSnapshot(range: range);
    if (seq != _requestSeq) return;
    result.fold(
      (error) => emit(AnalysisState.error(error)),
      (snapshot) => emit(
        AnalysisState.loaded(
          snapshot: snapshot,
          range: range,
          viewMode: AnalysisViewMode.expenseOverview,
        ),
      ),
    );
  }

  Future<void> _onPeriodShifted(
    AnalysisPeriodShifted event,
    Emitter<AnalysisState> emit,
  ) async {
    final current = state;
    if (current is! AnalysisLoaded || !current.range.canShift) return;
    if (event.delta > 0 && !current.range.canShiftNext(_nowProvider())) return;
    final nextRange = current.range.shift(event.delta);
    await _reload(current, nextRange, emit);
  }

  Future<void> _onPeriodSelected(
    AnalysisPeriodSelected event,
    Emitter<AnalysisState> emit,
  ) async {
    final current = state;
    if (current is AnalysisLoaded) {
      final mode = current.range.canShift ? current.range.mode : PeriodMode.monthly;
      final nextRange = PeriodRange.forMode(mode, event.date);
      await _reload(current, nextRange, emit);
    } else {
      final seq = ++_requestSeq;
      final nextRange = PeriodRange.forMode(PeriodMode.monthly, event.date);
      emit(const AnalysisState.loading());
      final result = await _getSnapshot(range: nextRange);
      if (seq != _requestSeq) return;
      result.fold(
        (error) => emit(AnalysisState.error(error)),
        (snapshot) => emit(AnalysisState.loaded(snapshot: snapshot, range: nextRange)),
      );
    }
  }

  Future<void> _onModeChanged(
    AnalysisModeChanged event,
    Emitter<AnalysisState> emit,
  ) async {
    final current = state;
    final anchor = current is AnalysisLoaded ? current.range.anchor : _nowProvider();
    final nextRange = PeriodRange.forMode(event.mode, anchor);
    if (current is AnalysisLoaded) {
      await _reload(current, nextRange, emit);
    } else {
      final seq = ++_requestSeq;
      emit(const AnalysisState.loading());
      final result = await _getSnapshot(range: nextRange);
      if (seq != _requestSeq) return;
      result.fold(
        (error) => emit(AnalysisState.error(error)),
        (snapshot) => emit(AnalysisState.loaded(snapshot: snapshot, range: nextRange)),
      );
    }
  }

  void _onViewChanged(
    AnalysisViewChanged event,
    Emitter<AnalysisState> emit,
  ) {
    final current = state;
    if (current is AnalysisLoaded) {
      emit(current.copyWith(viewMode: event.view, errorMessage: null));
    }
  }

  Future<void> _onRefreshed(
    AnalysisRefreshed event,
    Emitter<AnalysisState> emit,
  ) async {
    final current = state;
    if (current is AnalysisLoaded) {
      await _reload(current, current.range, emit);
    } else {
      add(const AnalysisEvent.started());
    }
  }

  Future<void> _reload(
    AnalysisLoaded current,
    PeriodRange nextRange,
    Emitter<AnalysisState> emit,
  ) async {
    final seq = ++_requestSeq;
    emit(current.copyWith(range: nextRange, isRefreshing: true, errorMessage: null));
    final result = await _getSnapshot(range: nextRange);
    if (seq != _requestSeq) return;
    result.fold(
      (error) => emit(
        current.copyWith(
          isRefreshing: false,
          errorMessage: error.displayMessage,
        ),
      ),
      (snapshot) => emit(
        current.copyWith(
          snapshot: snapshot,
          range: nextRange,
          viewMode: (!snapshot.hasAnyBudgets && current.viewMode == AnalysisViewMode.budgetOverview)
              ? AnalysisViewMode.expenseOverview
              : current.viewMode,
          isRefreshing: false,
          errorMessage: null,
        ),
      ),
    );
  }
}
