import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/domain/usecases/get_analysis_snapshot_usecase.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:amberfly/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:amberfly/features/analysis/presentation/widgets/flow_bar_chart.dart';
import 'package:amberfly/features/analysis/presentation/widgets/net_worth_sparkline.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAnalysisSnapshotUseCase extends Mock
    implements GetAnalysisSnapshotUseCase {}

void main() {
  group('FlowBarChart.niceCeiling', () {
    test('returns clean rounded ceilings across magnitude buckets', () {
      expect(FlowBarChart.niceCeiling(0, 2), 100);
      expect(FlowBarChart.niceCeiling(-500, 2), 100);
      expect(FlowBarChart.niceCeiling(7500, 2), 7500);
      expect(FlowBarChart.niceCeiling(8000, 2), 10000);
      expect(FlowBarChart.niceCeiling(42000, 2), 50000);
      expect(FlowBarChart.niceCeiling(175000, 2), 200000);
      expect(FlowBarChart.niceCeiling(850000, 2), 1000000);
      expect(FlowBarChart.niceCeiling(4200000, 2), 5000000);
      expect(FlowBarChart.niceCeiling(18500000, 2), 20000000);
      expect(FlowBarChart.niceCeiling(25000000, 2), 30000000);
      expect(FlowBarChart.niceCeiling(1250, 0), 1500);
    });
  });

  group('FlowBarChart paired rendering & interaction', () {
    final months = <DateTime>[
      DateTime(2026, 7),
      DateTime(2026, 8),
      DateTime(2026, 9),
      DateTime(2026, 10),
      DateTime(2026, 11),
      DateTime(2026, 12),
    ];
    final labels = <String>['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    List<FlowBarItem> buildBars(List<int> amounts) => [
          for (var i = 0; i < amounts.length; i++)
            FlowBarItem(
              label: labels[i],
              start: months[i],
              amountMinor: amounts[i],
              isCurrent: i == amounts.length - 1,
            ),
        ];

    testWidgets(
      'renders paired income/expense legend, selects month, and jumps on second tap',
      (tester) async {
        FlowBarItem? jumped;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: FlowBarChart(
                  bars: buildBars([10000, 20000, 15000, 30000, 25000, 18000]),
                  incomeBars:
                      buildBars([40000, 40000, 30000, 45000, 40000, 50000]),
                  currencyCode: 'USD',
                  currencySymbol: r'$',
                  decimalPlaces: 2,
                  isExpense: true,
                  onBarTap: (bar) => jumped = bar,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Active default is current month (Dec): net = +$ 320.00
        expect(find.text('Dec'), findsNWidgets(2)); // header + x-axis button
        expect(find.text(r'+$ 320.00'), findsOneWidget);
        expect(find.text('analysis.income_short'), findsOneWidget);
        expect(find.text('analysis.expense_short'), findsOneWidget);

        // First tap on Nov selects it without jumping
        await tester.tap(find.text('Nov'));
        await tester.pumpAndSettle();
        expect(jumped, isNull);
        expect(find.text(r'+$ 150.00'), findsOneWidget);

        // Second tap on selected Nov triggers jump callback
        await tester.tap(find.text('Nov').last);
        await tester.pumpAndSettle();
        expect(jumped?.label, 'Nov');
        expect(jumped?.start, DateTime(2026, 11));
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('AnalysisScreen pinned period header & Quick Insights layout', () {
    late _MockGetAnalysisSnapshotUseCase getSnapshot;
    final range = PeriodRange.forMode(PeriodMode.monthly, DateTime(2026, 12, 15));

    setUpAll(() {
      registerFallbackValue(range);
    });

    setUp(() async {
      await sl.reset();
      getSnapshot = _MockGetAnalysisSnapshotUseCase();
      sl.registerFactory<AnalysisBloc>(
        () => AnalysisBloc(getSnapshot, nowProvider: () => DateTime(2026, 12, 15)),
      );
    });

    tearDown(() async {
      await sl.reset();
    });

    testWidgets(
      'pins period switcher above scroll view and stacks 3 Quick Insights as 2+1 without horizontal clip',
      (tester) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final snapshot = AnalysisSnapshot(
          range: range,
          periodExpenseMinor: 120000,
          periodIncomeMinor: 250000,
          periodNetMinor: 130000,
          projectedMonthEndExpenseMinor: 240000,
          biggestExpenseDescription: 'Mangsir Rent Payment',
          biggestExpenseMinor: 60000,
          currencyCode: 'USD',
          currencySymbol: r'$',
          avgDailySpendMinor: 4000,
          expenseCategories: const <CategoryBreakdownItem>[
            CategoryBreakdownItem(
              id: 'cat-rent',
              name: 'Housing & Utilities',
              amountMinor: 60000,
              share: 0.5,
              shareBasisPoints: 5000,
              transactionCount: 2,
            ),
            CategoryBreakdownItem(
              id: 'cat-food',
              name: 'Food',
              amountMinor: 30000,
              share: 0.25,
              shareBasisPoints: 2500,
              transactionCount: 8,
            ),
            CategoryBreakdownItem(
              id: 'cat-misc',
              name: 'Misc',
              amountMinor: 30000,
              share: 0.25,
              shareBasisPoints: 2500,
              transactionCount: 4,
            ),
          ],
          netWorthSparklineMinor: List<int>.generate(30, (i) => 100000 + i * 1000),
        );

        when(() => getSnapshot(range: any(named: 'range')))
            .thenAnswer((_) async => Right(snapshot));

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: const AnalysisScreen(),
          ),
        );
        await tester.pumpAndSettle();

        // Verify period switcher scrolls up past the 64dp header, then stays pinned
        final headerBefore = tester.getTopLeft(find.text(range.label())).dy;
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -160));
        await tester.pumpAndSettle();
        final headerPinned = tester.getTopLeft(find.text(range.label())).dy;
        expect(headerPinned, closeTo(headerBefore - 64.0, 0.5));
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -160));
        await tester.pumpAndSettle();
        final headerAfter = tester.getTopLeft(find.text(range.label())).dy;
        expect(headerAfter, closeTo(headerPinned, 0.5));

        // Primary view is above the fold; scroll down to reveal Quick Insights & NetWorthSparkline
        await tester.scrollUntilVisible(
          find.byType(NetWorthSparkline),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(find.byType(NetWorthSparkline), findsOneWidget);
        expect(find.text('analysis.projected_month_end'), findsOneWidget);
        expect(find.text('analysis.top_category'), findsOneWidget);
        expect(find.text('analysis.biggest_expense'), findsOneWidget);

        // Verify 2-column top row + full-width bottom card
        final projectedRect =
            tester.getRect(find.text('analysis.projected_month_end'));
        final topCatRect = tester.getRect(find.text('analysis.top_category'));
        final biggestRect = tester.getRect(find.text('analysis.biggest_expense'));
        expect(projectedRect.top, closeTo(topCatRect.top, 2.0));
        expect(biggestRect.top, greaterThan(topCatRect.bottom));
        expect(biggestRect.right, lessThanOrEqualTo(360.0));
        expect(tester.takeException(), isNull);
      },
    );
  });
}
