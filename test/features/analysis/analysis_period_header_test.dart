import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_period_header.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final range = PeriodRange.forMode(
    PeriodMode.monthly,
    DateTime(2026, 3, 15),
  );
  const modes = <PeriodMode>[
    PeriodMode.daily,
    PeriodMode.monthly,
    PeriodMode.yearly,
  ];

  testWidgets(
      'AnalysisPeriodHeader opens period mode sheet and emits new mode',
      (tester) async {
    PeriodMode? selected;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkFor('nordic'),
        home: Scaffold(
          body: AnalysisPeriodHeader(
            range: range,
            modes: modes,
            onShiftPeriod: (_) {},
            onSelectPeriod: (_) {},
            onModeChanged: (mode) => selected = mode,
          ),
        ),
      ),
    );

    expect(find.text('1M'), findsOneWidget);

    await tester.tap(find.text('1M'));
    await tester.pumpAndSettle();

    expect(find.text('period.daily'), findsOneWidget);
    expect(find.text('period.monthly'), findsOneWidget);
    expect(find.text('period.yearly'), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);

    await tester.tap(find.text('period.yearly'));
    await tester.pumpAndSettle();

    expect(selected, PeriodMode.yearly);
  });

  testWidgets(
      'AnalysisPeriodHeader does not emit when tapping already-selected mode',
      (tester) async {
    var called = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkFor('nordic'),
        home: Scaffold(
          body: AnalysisPeriodHeader(
            range: range,
            modes: modes,
            onShiftPeriod: (_) {},
            onSelectPeriod: (_) {},
            onModeChanged: (_) => called = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('1M'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('period.monthly'));
    await tester.pumpAndSettle();

    expect(called, isFalse);
  });
}
