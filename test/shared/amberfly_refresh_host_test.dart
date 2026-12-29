import 'dart:async';

import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'AmberflyRefreshHost tracks pull phases, supports custom indicatorBuilder, and triggers onRefresh on release',
    (tester) async {
      final completer = Completer<void>();
      var refreshCalls = 0;
      final seenPhases = <AmberflyRefreshPhase>[];

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AmberflyRefreshHost(
              topInset: 48.0,
              triggerDistance: 80.0,
              onRefresh: () {
                refreshCalls++;
                return completer.future;
              },
              indicatorBuilder: (context, phase, progress) {
                seenPhases.add(phase);
                return SizedBox(
                  key: ValueKey<String>('custom-${phase.name}'),
                  width: 24,
                  height: 24,
                );
              },
              child: const CustomScrollView(
                physics: BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(child: SizedBox(height: 1200)),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(seenPhases, contains(AmberflyRefreshPhase.idle));

      // Drag past triggerDistance (80dp) with bouncing physics damping (~0.5x).
      final gesture = await tester.startGesture(const Offset(200, 300));
      for (var i = 0; i < 15; i++) {
        await gesture.moveBy(const Offset(0, 20));
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(seenPhases, contains(AmberflyRefreshPhase.pulling));
      expect(seenPhases, contains(AmberflyRefreshPhase.armed));
      expect(refreshCalls, 0);

      // Release triggers onRefresh immediately without mutating scroll layout.
      await gesture.up();
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 16));
      expect(refreshCalls, 1, reason: 'phases=$seenPhases');
      expect(seenPhases, contains(AmberflyRefreshPhase.refreshing));

      // Completing onRefresh returns indicator to idle cleanly.
      completer.complete();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey<String>('custom-idle')), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
