import 'dart:async';

import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/domain/usecases/get_analysis_snapshot_usecase.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_event.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAnalysisSnapshotUseCase extends Mock implements GetAnalysisSnapshotUseCase {}

void main() {
  late _MockGetAnalysisSnapshotUseCase getSnapshot;
  final anchor = DateTime(2026, 12, 15);
  final decRange = PeriodRange.forMode(PeriodMode.monthly, anchor);
  final novRange = decRange.shift(-1);
  final q4Range = PeriodRange.forMode(PeriodMode.threeMonths, decRange.anchor);

  AnalysisSnapshot makeSnapshot(PeriodRange range, {int expense = 10000, int income = 25000}) {
    return AnalysisSnapshot(
      range: range,
      periodExpenseMinor: expense,
      periodIncomeMinor: income,
      periodNetMinor: income - expense,
      currencyCode: 'USD',
      currencySymbol: r'$',
      avgDailySpendMinor: expense ~/ 30,
    );
  }

  setUpAll(() {
    registerFallbackValue(decRange);
  });

  setUp(() {
    getSnapshot = _MockGetAnalysisSnapshotUseCase();
  });

  AnalysisBloc buildBloc() => AnalysisBloc(getSnapshot, nowProvider: () => anchor);

  group('AnalysisBloc', () {
    blocTest<AnalysisBloc, AnalysisState>(
      'emits [loading, loaded] on started success',
      build: () {
        when(() => getSnapshot(range: any(named: 'range'))).thenAnswer(
          (_) async => Right(makeSnapshot(decRange)),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const AnalysisEvent.started()),
      expect: () => [
        const AnalysisState.loading(),
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: decRange,
          viewMode: AnalysisViewMode.expenseOverview,
        ),
      ],
    );

    blocTest<AnalysisBloc, AnalysisState>(
      'emits [loading, error] on started failure',
      build: () {
        when(() => getSnapshot(range: any(named: 'range'))).thenAnswer(
          (_) async => const Left(AppError.storage('DB error')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const AnalysisEvent.started()),
      expect: () => [
        const AnalysisState.loading(),
        const AnalysisState.error(AppError.storage('DB error')),
      ],
    );

    blocTest<AnalysisBloc, AnalysisState>(
      'shifts period and reloads snapshot',
      build: () {
        when(() => getSnapshot(range: any(named: 'range'))).thenAnswer(
          (_) async => Right(makeSnapshot(novRange, expense: 5000)),
        );
        return buildBloc();
      },
      seed: () => AnalysisState.loaded(
        snapshot: makeSnapshot(decRange),
        range: decRange,
      ),
      act: (bloc) => bloc.add(const AnalysisEvent.periodShifted(-1)),
      expect: () => [
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: novRange,
          isRefreshing: true,
        ),
        AnalysisState.loaded(
          snapshot: makeSnapshot(novRange, expense: 5000),
          range: novRange,
          isRefreshing: false,
        ),
      ],
    );

    blocTest<AnalysisBloc, AnalysisState>(
      'changes period mode and reloads snapshot',
      build: () {
        when(() => getSnapshot(range: any(named: 'range'))).thenAnswer(
          (_) async => Right(makeSnapshot(q4Range, expense: 30000)),
        );
        return buildBloc();
      },
      seed: () => AnalysisState.loaded(
        snapshot: makeSnapshot(decRange),
        range: decRange,
      ),
      act: (bloc) => bloc.add(const AnalysisEvent.modeChanged(PeriodMode.threeMonths)),
      expect: () => [
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: q4Range,
          isRefreshing: true,
        ),
        AnalysisState.loaded(
          snapshot: makeSnapshot(q4Range, expense: 30000),
          range: q4Range,
          isRefreshing: false,
        ),
      ],
    );

    blocTest<AnalysisBloc, AnalysisState>(
      'switches view mode locally without reloading',
      build: buildBloc,
      seed: () => AnalysisState.loaded(
        snapshot: makeSnapshot(decRange),
        range: decRange,
      ),
      act: (bloc) => bloc.add(const AnalysisEvent.viewChanged(AnalysisViewMode.accountAnalysis)),
      expect: () => [
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: decRange,
          viewMode: AnalysisViewMode.accountAnalysis,
        ),
      ],
      verify: (_) {
        verifyNever(() => getSnapshot(range: any(named: 'range')));
      },
    );

    blocTest<AnalysisBloc, AnalysisState>(
      'jumps to selected period date and reloads snapshot',
      build: () {
        final jul2025 = PeriodRange.forMode(PeriodMode.monthly, DateTime(2025, 7, 1));
        when(() => getSnapshot(range: any(named: 'range'))).thenAnswer(
          (_) async => Right(makeSnapshot(jul2025, expense: 8000)),
        );
        return buildBloc();
      },
      seed: () => AnalysisState.loaded(
        snapshot: makeSnapshot(decRange),
        range: decRange,
      ),
      act: (bloc) => bloc.add(AnalysisEvent.periodSelected(DateTime(2025, 7, 1))),
      expect: () {
        final jul2025 = PeriodRange.forMode(PeriodMode.monthly, DateTime(2025, 7, 1));
        return [
          AnalysisState.loaded(
            snapshot: makeSnapshot(decRange),
            range: jul2025,
            isRefreshing: true,
          ),
          AnalysisState.loaded(
            snapshot: makeSnapshot(jul2025, expense: 8000),
            range: jul2025,
            isRefreshing: false,
          ),
        ];
      },
    );

    blocTest<AnalysisBloc, AnalysisState>(
      'refreshes current period snapshot',
      build: () {
        when(() => getSnapshot(range: any(named: 'range'))).thenAnswer(
          (_) async => Right(makeSnapshot(decRange, expense: 12000)),
        );
        return buildBloc();
      },
      seed: () => AnalysisState.loaded(
        snapshot: makeSnapshot(decRange),
        range: decRange,
      ),
      act: (bloc) => bloc.add(const AnalysisEvent.refreshed()),
      expect: () => [
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: decRange,
          isRefreshing: true,
        ),
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange, expense: 12000),
          range: decRange,
          isRefreshing: false,
        ),
      ],
    );

    test('drops stale response on rapid period shifts', () async {
      final octRange = novRange.shift(-1);
      final novCompleter = Completer<Either<AppError, AnalysisSnapshot>>();
      final octCompleter = Completer<Either<AppError, AnalysisSnapshot>>();

      when(() => getSnapshot(range: novRange)).thenAnswer((_) => novCompleter.future);
      when(() => getSnapshot(range: octRange)).thenAnswer((_) => octCompleter.future);

      final bloc = buildBloc();
      bloc.emit(
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: decRange,
        ),
      );

      final states = <AnalysisState>[];
      final sub = bloc.stream.listen(states.add);

      bloc.add(const AnalysisEvent.periodShifted(-1));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const AnalysisEvent.periodShifted(-1));
      await Future<void>.delayed(Duration.zero);

      octCompleter.complete(Right(makeSnapshot(octRange, expense: 7000)));
      await Future<void>.delayed(Duration.zero);
      novCompleter.complete(Right(makeSnapshot(novRange, expense: 5000)));
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: novRange,
          isRefreshing: true,
        ),
        AnalysisState.loaded(
          snapshot: makeSnapshot(decRange),
          range: octRange,
          isRefreshing: true,
        ),
        AnalysisState.loaded(
          snapshot: makeSnapshot(octRange, expense: 7000),
          range: octRange,
          isRefreshing: false,
        ),
      ]);

      await sub.cancel();
      await bloc.close();
    });
  });
}
