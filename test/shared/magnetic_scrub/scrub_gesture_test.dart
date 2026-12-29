import 'package:amberfly/shared/widgets/magnetic_scrub/magnetic_scrub.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildHost({
    required int selectedIndex,
    required ValueChanged<int> onSelected,
    double? externalPosition,
    VoidCallback? onStopCrossed,
    void Function(ScrubState)? onBuild,
  }) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: SizedBox(
          width: 400,
          height: 60,
          child: ScrubGesture(
            itemCount: 4,
            selectedIndex: selectedIndex,
            externalPosition: externalPosition,
            onSelected: onSelected,
            onStopCrossed: onStopCrossed,
            builder: (context, state, select) {
              onBuild?.call(state);
              return Row(
                children: [
                  for (var i = 0; i < 4; i++)
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => select(i),
                        child: Center(child: Text('Tab $i')),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  testWidgets('drag commits mid-drag, fires onStopCrossed once per stop, and tap works', (
    tester,
  ) async {
    var selected = 0;
    var crossedCount = 0;

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) => buildHost(
          selectedIndex: selected,
          onSelected: (i) => setState(() => selected = i),
          onStopCrossed: () => crossedCount++,
        ),
      ),
    );

    // Tap Tab 2
    await tester.tap(find.text('Tab 2'));
    await tester.pump();
    expect(selected, 2);

    // Drag left from Tab 2 (x=250): clear touch slop (-25), then move -80 past Tab 1 commit threshold (x=175)
    final center = tester.getCenter(find.text('Tab 2'));
    final gesture = await tester.startGesture(center);
    await tester.pump();
    await gesture.moveBy(const Offset(-25, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-80, 0));
    await tester.pump();
    expect(selected, 1);
    expect(crossedCount, 1);

    await gesture.up();
    await tester.pump();
  });

  testWidgets('externalPosition updates idle state and is ignored during drag', (
    tester,
  ) async {
    ScrubState? latest;

    await tester.pumpWidget(
      buildHost(
        selectedIndex: 0,
        externalPosition: 0.4,
        onSelected: (_) {},
        onStopCrossed: () {},
        onBuild: (s) => latest = s,
      ),
    );
    expect(latest?.position, closeTo(0.4, 1e-6));
    expect(latest?.isDragging, isFalse);

    final gesture = await tester.startGesture(tester.getCenter(find.text('Tab 0')));
    await tester.pump();
    await gesture.moveBy(const Offset(30, 0));
    await tester.pump();
    expect(latest?.isDragging, isTrue);

    // External update mid-drag should not overwrite drag state
    await tester.pumpWidget(
      buildHost(
        selectedIndex: 0,
        externalPosition: 1.9,
        onSelected: (_) {},
        onStopCrossed: () {},
        onBuild: (s) => latest = s,
      ),
    );
    expect(latest?.isDragging, isTrue);
    expect(latest!.position, lessThan(1.0));

    await gesture.up();
    await tester.pump();
    expect(latest?.isDragging, isFalse);
  });
}
