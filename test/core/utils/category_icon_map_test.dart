import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final palette = AppTheme.light.extension<AmberflyThemeExtension>()!;

  group('CategoryIconMap', () {
    test('selectableIcons has ~28-32 unique keys and unique icons', () {
      expect(CategoryIconMap.selectableIcons.length, inInclusiveRange(28, 32));
      final keys = CategoryIconMap.selectableIcons.map((e) => e.key).toSet();
      final icons = CategoryIconMap.selectableIcons.map((e) => e.icon).toSet();
      expect(keys.length, CategoryIconMap.selectableIcons.length);
      expect(icons.length, CategoryIconMap.selectableIcons.length);
      for (final key in keys) {
        expect(key, matches(RegExp(r'^[a-z0-9_]+$')));
      }
    });

    test('pastelCategoryHexes contains 20 valid 6-char hex codes', () {
      expect(CategoryIconMap.pastelCategoryHexes, hasLength(20));
      expect(CategoryIconMap.pastelCategoryHexes.toSet(), hasLength(20));
      for (final hex in CategoryIconMap.pastelCategoryHexes) {
        expect(hex, matches(RegExp(r'^[0-9A-F]{6}$')));
      }
    });

    test('iconByKey resolves normalized keys and rejects unknown values', () {
      expect(CategoryIconMap.iconByKey('restaurant'), Icons.restaurant_rounded);
      expect(CategoryIconMap.iconByKey('  FLIGHT '), Icons.flight_rounded);
      expect(CategoryIconMap.iconByKey(null), isNull);
      expect(CategoryIconMap.iconByKey('   '), isNull);
      expect(CategoryIconMap.iconByKey('does_not_exist'), isNull);
    });

    test('resolve uses explicit iconKey while preserving name-based color', () {
      final auto = CategoryIconMap.resolve('Groceries', palette);
      final overridden = CategoryIconMap.resolve(
        'Groceries',
        palette,
        iconKey: 'flight',
      );
      expect(overridden.icon, Icons.flight_rounded);
      expect(overridden.color, auto.color);
    });

    test('resolve falls back to name-based icon when iconKey is invalid', () {
      final auto = CategoryIconMap.resolve('Coffee', palette);
      final fallback = CategoryIconMap.resolve(
        'Coffee',
        palette,
        iconKey: 'invalid_key',
      );
      expect(fallback.icon, auto.icon);
      expect(fallback.color, auto.color);
    });
  });
}
