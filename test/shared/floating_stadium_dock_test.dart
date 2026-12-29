import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/shared/widgets/glass/floating_stadium_dock.dart';
import 'package:amberfly/shared/widgets/magnetic_scrub/magnetic_scrub.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const items = <StadiumDockItem>[
    StadiumDockItem(
      label: 'Records',
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long_rounded,
      semanticHint: 'Open Records',
    ),
    StadiumDockItem(
      label: 'Analysis',
      icon: Icons.bar_chart_outlined,
      selectedIcon: Icons.bar_chart_rounded,
      semanticHint: 'Open Analysis',
    ),
    StadiumDockItem(
      label: 'Accounts',
      icon: Icons.account_balance_wallet_outlined,
      selectedIcon: Icons.account_balance_wallet_rounded,
      semanticHint: 'Open Accounts',
    ),
    StadiumDockItem(
      label: 'More',
      icon: Icons.tune_outlined,
      selectedIcon: Icons.tune_rounded,
      semanticHint: 'Open More',
    ),
  ];

  Widget buildDock({
    required int selectedIndex,
    required ValueChanged<int> onSelected,
    double? pageOffset,
  }) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 360,
            child: FloatingStadiumDock(
              items: items,
              selectedIndex: selectedIndex,
              pageOffset: pageOffset,
              onSelected: onSelected,
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('tap and horizontal scrub select tabs in order', (tester) async {
    var selected = 0;
    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) => buildDock(
          selectedIndex: selected,
          onSelected: (i) => setState(() => selected = i),
        ),
      ),
    );

    await tester.tap(find.text('Accounts'));
    await tester.pumpAndSettle();
    expect(selected, 2);

    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Accounts')),
    );
    await tester.pump();
    await gesture.moveBy(const Offset(-25, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-70, 0));
    await tester.pump();
    expect(selected, 1);

    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('tracks external pageOffset when idle', (tester) async {
    await tester.pumpWidget(
      buildDock(selectedIndex: 0, onSelected: (_) {}, pageOffset: 1.5),
    );
    await tester.pump();

    final positioned = tester.widget<AnimatedPositioned>(
      find.byType(AnimatedPositioned),
    );
    final dockWidth = tester.getSize(find.byType(ScrubGesture)).width;
    expect(positioned.left, closeTo(1.5 * (dockWidth / 4), 0.1));
  });
}
