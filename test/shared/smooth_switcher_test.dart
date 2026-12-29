import 'package:amberfly/shared/widgets/smooth_switcher.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('SmoothSwitcher smoothly interpolates width and cross-fades', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SmoothSwitcher(
              child: Text('Today', key: ValueKey('today')),
            ),
          ),
        ),
      ),
    );
    final startWidth = tester.getSize(find.byType(SmoothSwitcher)).width;

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: SmoothSwitcher(
              child: Text('Dec 24, Thursday', key: ValueKey('dec24')),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 60));
    final midWidth = tester.getSize(find.byType(SmoothSwitcher)).width;

    await tester.pumpAndSettle();
    final endWidth = tester.getSize(find.byType(SmoothSwitcher)).width;

    expect(midWidth, greaterThan(startWidth));
    expect(midWidth, lessThan(endWidth));
    expect(find.text('Today'), findsNothing);
    expect(find.text('Dec 24, Thursday'), findsOneWidget);
  });

  testWidgets('SmoothSwitcher snaps cleanly when animations are disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          home: Scaffold(
            body: Center(
              child: SmoothSwitcher(
                child: Text('A', key: ValueKey('a')),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          home: Scaffold(
            body: Center(
              child: SmoothSwitcher(
                child: Text('Longer Label', key: ValueKey('b')),
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('A'), findsNothing);
    expect(find.text('Longer Label'), findsOneWidget);
  });
}
