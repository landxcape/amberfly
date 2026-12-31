import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AppTheme caches identical ThemeData per brightness and preset', () {
    final lightA = AppTheme.lightFor('nordic');
    final lightB = AppTheme.lightFor('NORDIC');
    final darkA = AppTheme.darkFor('nordic');
    final darkB = AppTheme.darkFor('nordic');

    expect(identical(lightA, lightB), isTrue);
    expect(identical(darkA, darkB), isTrue);
    expect(identical(lightA, darkA), isFalse);

    final lightOther = AppTheme.lightFor('sea_glass');
    expect(identical(lightA, lightOther), isFalse);
  });

  test('AppTheme invalidates cache when custom palette changes', () {
    const specA = CustomPaletteSpec(hue: 180, saturation: 0.5);
    const specAEqual = CustomPaletteSpec(hue: 180, saturation: 0.5);
    const specB = CustomPaletteSpec(hue: 240, saturation: 0.55);

    final first = AppTheme.darkFor('custom', customPalette: specA);
    final hit = AppTheme.darkFor('custom', customPalette: specAEqual);
    final miss = AppTheme.darkFor('custom', customPalette: specB);

    expect(identical(first, hit), isTrue);
    expect(identical(first, miss), isFalse);
  });
}
