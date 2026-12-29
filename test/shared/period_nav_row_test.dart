import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/shared/widgets/period_nav_row.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'PeriodNavRow disables next on current period, shows Today on past, supports long-press and swipe',
    (tester) async {
      var jumped = false;
      var delta = 0;

      final current = PeriodRange.forMode(PeriodMode.monthly, DateTime.now());
      final past = current.shift(-2);

      expect(current.canShiftNext(), isFalse);
      expect(past.canShiftNext(), isTrue);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: PeriodNavRow(
              period: current,
              onPrevious: () => delta = -1,
              onNext: () => delta = 1,
              onPeriodTap: () {},
              onJumpToCurrent: () => jumped = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('period.jump_current'), findsNothing);
      // Next button must be disabled on the current period.
      await tester.tap(find.byIcon(Icons.chevron_right_rounded));
      expect(delta, 0);

      // Swipe right -> previous period.
      await tester.fling(find.byType(PeriodNavRow), const Offset(150, 0), 800);
      expect(delta, -1);

      // Swipe left on current period -> blocked (cannot move into future).
      delta = 0;
      await tester.fling(find.byType(PeriodNavRow), const Offset(-150, 0), 800);
      expect(delta, 0);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: PeriodNavRow(
              period: past,
              onPrevious: () => delta = -1,
              onNext: () => delta = 1,
              onPeriodTap: () {},
              onJumpToCurrent: () => jumped = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('period.jump_current'), findsOneWidget);
      await tester.tap(find.text('period.jump_current'));
      expect(jumped, isTrue);

      jumped = false;
      await tester.longPress(find.text(past.label()));
      expect(jumped, isTrue);

      // Swipe left on past period -> next period.
      delta = 0;
      await tester.fling(find.byType(PeriodNavRow), const Offset(-150, 0), 800);
      expect(delta, 1);

      expect(tester.takeException(), isNull);
    },
  );
}
