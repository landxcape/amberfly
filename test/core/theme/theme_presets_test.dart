import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void _expectPresetContrast(ThemePreset preset, {CustomPaletteSpec? customSpec}) {
  for (final isDark in [false, true]) {
    final theme = isDark
        ? AppTheme.darkFor(preset.id, customPalette: customSpec)
        : AppTheme.lightFor(preset.id, customPalette: customSpec);
    final ext = theme.extension<AmberflyThemeExtension>();
    final label = '${preset.id} (${isDark ? 'dark' : 'light'})';
    expect(ext, isNotNull, reason: '$label extension');

    final scheme = theme.colorScheme;
    expect(
      AppColors.contrastRatio(ext!.textPrimary, ext.bg),
      greaterThanOrEqualTo(4.5),
      reason: '$label textPrimary on bg',
    );
    expect(
      AppColors.contrastRatio(ext.textPrimary, ext.surface),
      greaterThanOrEqualTo(4.5),
      reason: '$label textPrimary on surface',
    );
    expect(
      AppColors.contrastRatio(ext.textSecondary, ext.bg),
      greaterThanOrEqualTo(4.5),
      reason: '$label textSecondary on bg',
    );
    expect(
      AppColors.contrastRatio(scheme.onPrimary, scheme.primary),
      greaterThanOrEqualTo(4.5),
      reason: '$label onPrimary on primary',
    );
    expect(
      AppColors.contrastRatio(ext.accentText, ext.bg),
      greaterThanOrEqualTo(4.5),
      reason: '$label accentText on bg',
    );
    expect(
      AppColors.contrastRatio(ext.onAccentContainer, ext.accentContainer),
      greaterThanOrEqualTo(4.5),
      reason: '$label onAccentContainer on accentContainer',
    );
    for (final entry in {
      'incomeText': ext.incomeText,
      'expenseText': ext.expenseText,
      'transferText': ext.transferText,
      'pendingText': ext.pendingText,
    }.entries) {
      expect(
        AppColors.contrastRatio(entry.value, ext.bg),
        greaterThanOrEqualTo(4.5),
        reason: '$label ${entry.key} on bg',
      );
      expect(
        AppColors.contrastRatio(entry.value, ext.accentContainer),
        greaterThanOrEqualTo(4.5),
        reason: '$label ${entry.key} on accentContainer',
      );
    }
  }
}

void main() {
  test('contains 20 curated presets (6 featured in order + 14 more) with nordic default', () {
    expect(AppColors.presets.length, 20);
    expect(AppColors.defaultPresetId, 'nordic');
    expect(
      AppColors.featuredPresets.map((p) => p.id).toList(),
      const [
        'nordic',
        'amber_glass',
        'sunset_milk',
        'slate_ink',
        'glacier_mist',
        'sandstone',
      ],
    );
    expect(AppColors.morePresets.length, 14);
    expect(AppColors.presetById('unknown').id, 'nordic');
    expect(AppColors.presetById('custom').id, 'nordic');
    expect(AppColors.presetById('peach_sorbet').id, 'nordic');
  });

  test('AppTheme.light and dark forward to default nordic preset', () {
    final lightDefault = AppTheme.light;
    final lightNordic = AppTheme.lightFor('nordic');
    expect(lightDefault.colorScheme.primary, lightNordic.colorScheme.primary);
    expect(
      lightDefault.scaffoldBackgroundColor,
      lightNordic.scaffoldBackgroundColor,
    );

    final darkDefault = AppTheme.dark;
    final darkNordic = AppTheme.darkFor('nordic');
    expect(darkDefault.colorScheme.primary, darkNordic.colorScheme.primary);
    expect(
      darkDefault.scaffoldBackgroundColor,
      darkNordic.scaffoldBackgroundColor,
    );
  });

  test('all 20 curated presets build in light and dark with >=4.5:1 WCAG contrast', () {
    for (final preset in AppColors.presets) {
      _expectPresetContrast(preset);
    }
  });

  test('CustomPaletteSpec JSON round-trip and clamping', () {
    const raw = CustomPaletteSpec(
      hue: 375.0,
      saturation: 0.99,
      isDuo: true,
      secondaryHue: -30.0,
      secondarySaturation: 0.05,
    );
    final decoded = CustomPaletteSpec.tryDecode(raw.toJsonString());
    expect(decoded, isNotNull);
    expect(decoded!.hue, 15.0);
    expect(decoded.saturation, CustomPaletteSpec.maxSaturation);
    expect(decoded.isDuo, isTrue);
    expect(decoded.secondaryHue, 330.0);
    expect(decoded.secondarySaturation, CustomPaletteSpec.minSaturation);
    expect(CustomPaletteSpec.tryDecode('not-json'), isNull);
  });

  test('buildCustomPreset sweeps hue 0..360 at min/mid/max saturation with >=4.5:1 contrast', () {
    for (var hue = 0.0; hue <= 360.0; hue += 15.0) {
      for (final sat in [0.25, 0.48, 0.72]) {
        for (final isDuo in [false, true]) {
          final spec = CustomPaletteSpec(
            hue: hue,
            saturation: sat,
            isDuo: isDuo,
            secondaryHue: (hue + 140.0) % 360.0,
            secondarySaturation: sat,
          );
          final preset = AppColors.buildCustomPreset(spec);
          _expectPresetContrast(preset, customSpec: spec);
        }
      }
    }
  });
}
