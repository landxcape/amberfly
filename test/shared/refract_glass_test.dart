import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refract_glass/refract_glass.dart';

void main() {
  test('RefractGlassStyle.lerp interpolates geometry and color fields cleanly', () {
    final narrow = RefractGlassStyle.narrowBar(Brightness.dark);
    final hero = RefractGlassStyle.fromBrightness(Brightness.light);
    final mid = RefractGlassStyle.lerp(narrow, hero, 0.5);

    expect(mid.bevelWidth, closeTo((narrow.bevelWidth + hero.bevelWidth) / 2, 0.01));
    expect(mid.refractStrength, closeTo((narrow.refractStrength + hero.refractStrength) / 2, 0.01));
    expect(mid.baseOpacity, closeTo((narrow.baseOpacity + hero.baseOpacity) / 2, 0.01));
  });

  testWidgets('RefractGlass renders fallback cleanly without ThemeExtension', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: RefractGlass(
              style: RefractGlassStyle.fromBrightness(Brightness.light).copyWith(
                bevelWidth: 9.0,
                refractStrength: 8.0,
              ),
              child: const Text('Glass'),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Glass'), findsOneWidget);
  });

  testWidgets('RefractGlass respects custom RefractGlassScope theme', (tester) async {
    final customTheme = RefractGlassTheme.fromBrightness(Brightness.dark).copyWith(
      hero: RefractGlassStyle.fromBrightness(Brightness.dark).copyWith(
        tintColor: const Color(0xFF123456),
        bevelWidth: 10.0,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: RefractGlassScope(
          data: customTheme,
          brightness: Brightness.dark,
          child: const Scaffold(
            body: Center(
              child: RefractGlass(child: Text('Themed')),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Themed'), findsOneWidget);
  });

  testWidgets('GrainSurface renders child cleanly without backdrop filter', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: GrainSurface(
              grainStrength: 0.04,
              child: Text('Grain'),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Grain'), findsOneWidget);
    expect(find.byType(BackdropFilter), findsNothing);
  });
}
