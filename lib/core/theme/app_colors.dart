import 'dart:convert';

import 'package:material_ui/material_ui.dart';

/// User-defined pastel-safe parameters for [AppColors.buildCustomPreset].
/// Saturation is clamped to `[minSaturation, maxSaturation]` so generated
/// palettes always stay milky/pastel and WCAG-compliant.
@immutable
class CustomPaletteSpec {
  const CustomPaletteSpec({
    required this.hue,
    this.saturation = 0.52,
    this.isDuo = false,
    this.secondaryHue = 195.0,
    this.secondarySaturation = 0.48,
  });

  static const double minSaturation = 0.25;
  static const double maxSaturation = 0.72;

  static const CustomPaletteSpec fallback = CustomPaletteSpec(
    hue: 210.0,
    saturation: 0.62,
    isDuo: false,
    secondaryHue: 32.0,
    secondarySaturation: 0.45,
  );

  final double hue;
  final double saturation;
  final bool isDuo;
  final double secondaryHue;
  final double secondarySaturation;

  CustomPaletteSpec normalized() => CustomPaletteSpec(
        hue: ((hue % 360.0) + 360.0) % 360.0,
        saturation: saturation.clamp(minSaturation, maxSaturation),
        isDuo: isDuo,
        secondaryHue: ((secondaryHue % 360.0) + 360.0) % 360.0,
        secondarySaturation:
            secondarySaturation.clamp(minSaturation, maxSaturation),
      );

  CustomPaletteSpec copyWith({
    double? hue,
    double? saturation,
    bool? isDuo,
    double? secondaryHue,
    double? secondarySaturation,
  }) {
    return CustomPaletteSpec(
      hue: hue ?? this.hue,
      saturation: saturation ?? this.saturation,
      isDuo: isDuo ?? this.isDuo,
      secondaryHue: secondaryHue ?? this.secondaryHue,
      secondarySaturation: secondarySaturation ?? this.secondarySaturation,
    );
  }

  Map<String, dynamic> toJson() {
    final n = normalized();
    return <String, dynamic>{
      'hue': n.hue,
      'saturation': n.saturation,
      'is_duo': n.isDuo,
      'secondary_hue': n.secondaryHue,
      'secondary_saturation': n.secondarySaturation,
    };
  }

  String toJsonString() => jsonEncode(toJson());

  static CustomPaletteSpec? tryDecode(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;
      final hue = (decoded['hue'] as num?)?.toDouble();
      final sat = (decoded['saturation'] as num?)?.toDouble();
      if (hue == null || sat == null || hue.isNaN || sat.isNaN) return null;
      final isDuo = decoded['is_duo'] == true;
      final secHue = (decoded['secondary_hue'] as num?)?.toDouble() ??
          ((hue + 150.0) % 360.0);
      final secSat = (decoded['secondary_saturation'] as num?)?.toDouble() ?? sat;
      return CustomPaletteSpec(
        hue: hue,
        saturation: sat,
        isDuo: isDuo,
        secondaryHue: secHue.isNaN ? ((hue + 150.0) % 360.0) : secHue,
        secondarySaturation: secSat.isNaN ? sat : secSat,
      ).normalized();
    } catch (_) {
      return null;
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CustomPaletteSpec &&
        other.hue == hue &&
        other.saturation == saturation &&
        other.isDuo == isDuo &&
        other.secondaryHue == secondaryHue &&
        other.secondarySaturation == secondarySaturation;
  }

  @override
  int get hashCode =>
      Object.hash(hue, saturation, isDuo, secondaryHue, secondarySaturation);
}

/// Immutable definition for one Vivid Pastel Glass & Grain theme preset.
@immutable
class ThemePreset {
  const ThemePreset({
    required this.id,
    required this.name,
    required this.lightAccent,
    required this.darkAccent,
    required this.lightCanvas,
    required this.darkCanvas,
    this.lightSecondary,
    this.darkSecondary,
    this.featured = false,
  });

  final String id;
  final String name;
  final Color lightAccent;
  final Color darkAccent;
  final Color lightCanvas;
  final Color darkCanvas;
  final Color? lightSecondary;
  final Color? darkSecondary;
  final bool featured;

  bool get isDuo => lightSecondary != null && darkSecondary != null;

  Color accentFor(Brightness brightness) =>
      brightness == Brightness.dark ? darkAccent : lightAccent;

  Color secondaryFor(Brightness brightness) {
    if (isDuo) {
      return brightness == Brightness.dark ? darkSecondary! : lightSecondary!;
    }
    return brightness == Brightness.dark
        ? AppColors.transferDark
        : AppColors.transferLight;
  }

  Color canvasFor(Brightness brightness) =>
      brightness == Brightness.dark ? darkCanvas : lightCanvas;

  Color surfaceFor(Brightness brightness) => brightness == Brightness.dark
      ? Color.lerp(darkCanvas, Colors.white, 0.04)!
      : AppColors.surfaceLight;

  Color raisedSurfaceFor(Brightness brightness) => brightness == Brightness.dark
      ? Color.lerp(darkCanvas, Colors.white, 0.085)!
      : Color.lerp(lightCanvas, AppColors.textPrimaryLight, 0.035)!;

  Color borderFor(Brightness brightness) => brightness == Brightness.dark
      ? Color.lerp(darkCanvas, Colors.white, 0.14)!
      : Color.lerp(lightCanvas, AppColors.textPrimaryLight, 0.10)!;

  /// Picks dark ink or white guaranteeing >=4.5:1 WCAG contrast on accent fills.
  Color onAccentFor(Brightness brightness) {
    final fill = accentFor(brightness);
    final darkRatio = AppColors.contrastRatio(AppColors.onPastelInk, fill);
    if (darkRatio >= 4.5) return AppColors.onPastelInk;
    final lightRatio = AppColors.contrastRatio(Colors.white, fill);
    return lightRatio >= darkRatio ? Colors.white : AppColors.onPastelInk;
  }

  /// Readable accent text guaranteed >=4.5:1 against neutral light/dark bg.
  Color accentTextFor(Brightness brightness) {
    final base = accentFor(brightness);
    final bg = canvasFor(brightness);
    if (brightness == Brightness.dark) {
      return AppColors.ensureContrast(base, bg, lighten: true);
    }
    return AppColors.ensureContrast(
      Color.lerp(base, AppColors.textPrimaryLight, 0.42)!,
      bg,
      lighten: false,
    );
  }

  Color accentContainerFor(Brightness brightness) {
    final base = surfaceFor(brightness);
    final acc = accentFor(brightness);
    return Color.lerp(base, acc, brightness == Brightness.dark ? 0.22 : 0.20)!;
  }

  /// Readable text on [accentContainerFor] guaranteed >=4.5:1 contrast.
  Color onAccentContainerFor(Brightness brightness) {
    final container = accentContainerFor(brightness);
    final base = accentFor(brightness);
    if (brightness == Brightness.dark) {
      return AppColors.ensureContrast(base, container, lighten: true);
    }
    return AppColors.ensureContrast(
      Color.lerp(base, AppColors.textPrimaryLight, 0.50)!,
      container,
      lighten: false,
    );
  }
}

/// Amberfly Vivid Pastel Glass & Grain palette (20 curated presets:
/// 6 featured + 14 more, plus mathematically safe custom pastel builder).
/// Semantic colors are always paired with sign/icon/label — never color-only.
class AppColors {
  const AppColors._();

  static const String defaultPresetId = 'nordic';
  static const String customPresetId = 'custom';

  // High-contrast ink for luminous pastel accent fills (both light & dark modes).
  static const Color onPastelInk = Color(0xFF181614);

  // Default brand tokens (nordic — vivid pastel / sorbet)
  static const Color amberPrimary = Color(0xFF6DAEE6);
  static const Color amberPrimaryLight = Color(0xFFA4D0F5);
  static const Color amberContainerLight = Color(0xFFE2EFFA);
  static const Color amberContainerDark = Color(0xFF394451);
  static const Color onAmberPrimaryLight = onPastelInk;
  static const Color onAmberPrimaryDark = onPastelInk;
  static const Color onAmberContainerLight = Color(0xFF3C5F7D);
  static const Color onAmberContainerDark = Color(0xFFA4D0F5);

  // Clean, barely tinted neutral surfaces — Dark (nordic canvas)
  static const Color bgDark = Color(0xFF12151A);
  static const Color surfaceDark = Color(0xFF1B1E23);
  static const Color surfaceMutedDark = Color(0xFF26292D);
  static const Color borderDark = Color(0xFF33363A);
  static const Color textPrimaryDark = Color(0xFFF2F1EE);
  static const Color textSecondaryDark = Color(0xFFB4B2AC);
  static const Color textTertiaryDark = Color(0xFF8B8882);

  // Clean, barely tinted neutral surfaces — Light (nordic canvas)
  static const Color bgLight = Color(0xFFF6F8FB);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceMutedLight = Color(0xFFEEF0F3);
  static const Color borderLight = Color(0xFFE0E2E5);
  static const Color textPrimaryLight = Color(0xFF1A1918);
  static const Color textSecondaryLight = Color(0xFF565451);
  static const Color textTertiaryLight = Color(0xFF74716C);

  // Shared Vivid Pastel Semantics (harmonized across all presets)
  static const Color incomeLight = Color(0xFF4CA37E);
  static const Color incomeDark = Color(0xFF86D4B2);
  static const Color incomeTextLight = Color(0xFF256D51);
  static const Color incomeTextDark = incomeDark;
  static const Color incomeBgLight = Color(0xFFE3F4EC);
  static const Color incomeBgDark = Color(0xFF182A22);

  static const Color expenseLight = Color(0xFFD46C6C);
  static const Color expenseDark = Color(0xFFF09E9B);
  static const Color expenseTextLight = Color(0xFFA33A3A);
  static const Color expenseTextDark = expenseDark;
  static const Color expenseBgLight = Color(0xFFFAEAEA);
  static const Color expenseBgDark = Color(0xFF2E1C1C);

  static const Color transferLight = Color(0xFF598DC2);
  static const Color transferDark = Color(0xFF92C2F0);
  static const Color transferTextLight = Color(0xFF2B5E94);
  static const Color transferTextDark = transferDark;
  static const Color transferBgLight = Color(0xFFE6F0FA);
  static const Color transferBgDark = Color(0xFF182430);

  static const Color warningLight = Color(0xFFC99B3E);
  static const Color warningDark = Color(0xFFEACA78);
  static const Color warningTextLight = Color(0xFF855D0E);
  static const Color warningTextDark = warningDark;
  static const Color warningBgLight = Color(0xFFFAF2DD);
  static const Color warningBgDark = Color(0xFF2B2414);

  static const Color errorLight = Color(0xFFD46C6C);
  static const Color errorDark = Color(0xFFF09E9B);

  static const Color transparent = Color(0x00000000);
  static const Color glassSpecularLight = Color(0xFFFFFFFF);
  static const Color glassShadowLight = Color(0x181A1918);

  /// WCAG 2.1 contrast ratio between two opaque colors.
  static double contrastRatio(Color a, Color b) {
    final la = a.computeLuminance();
    final lb = b.computeLuminance();
    final lighter = la > lb ? la : lb;
    final darker = la > lb ? lb : la;
    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Iteratively adjusts [foreground] lightness so its contrast against
  /// [background] is at least [minRatio].
  static Color ensureContrast(
    Color foreground,
    Color background, {
    required bool lighten,
    double minRatio = 4.5,
  }) {
    if (contrastRatio(foreground, background) >= minRatio) return foreground;
    var hsl = HSLColor.fromColor(foreground);
    for (var i = 0; i < 24; i++) {
      final nextL = lighten
          ? (hsl.lightness + 0.03).clamp(0.0, 0.98)
          : (hsl.lightness - 0.03).clamp(0.02, 1.0);
      if (nextL == hsl.lightness) break;
      hsl = hsl.withLightness(nextL);
      final candidate = hsl.toColor();
      if (contrastRatio(candidate, background) >= minRatio) return candidate;
    }
    return lighten ? Colors.white : onPastelInk;
  }

  /// Builds a guaranteed WCAG-safe vivid pastel [ThemePreset] from user HSL inputs.
  static ThemePreset buildCustomPreset(CustomPaletteSpec spec) {
    final n = spec.normalized();
    final lightAccent = ensureContrast(
      HSLColor.fromAHSL(1.0, n.hue, n.saturation, 0.68).toColor(),
      onPastelInk,
      lighten: true,
    );
    final darkAccent = ensureContrast(
      HSLColor.fromAHSL(
        1.0,
        n.hue,
        (n.saturation * 0.92).clamp(CustomPaletteSpec.minSaturation, 0.72),
        0.80,
      ).toColor(),
      onPastelInk,
      lighten: true,
    );
    final lightCanvas = HSLColor.fromAHSL(1.0, n.hue, 0.16, 0.974).toColor();
    final darkCanvas = HSLColor.fromAHSL(1.0, n.hue, 0.10, 0.082).toColor();

    Color? lightSecondary;
    Color? darkSecondary;
    if (n.isDuo) {
      lightSecondary = ensureContrast(
        HSLColor.fromAHSL(1.0, n.secondaryHue, n.secondarySaturation, 0.68)
            .toColor(),
        onPastelInk,
        lighten: true,
      );
      darkSecondary = ensureContrast(
        HSLColor.fromAHSL(
          1.0,
          n.secondaryHue,
          (n.secondarySaturation * 0.92)
              .clamp(CustomPaletteSpec.minSaturation, 0.72),
          0.80,
        ).toColor(),
        onPastelInk,
        lighten: true,
      );
    }

    return ThemePreset(
      id: customPresetId,
      name: 'Custom',
      lightAccent: lightAccent,
      darkAccent: darkAccent,
      lightCanvas: lightCanvas,
      darkCanvas: darkCanvas,
      lightSecondary: lightSecondary,
      darkSecondary: darkSecondary,
    );
  }

  // 20 curated vivid pastel / sorbet presets (6 Featured + 14 More)
  static const List<ThemePreset> presets = <ThemePreset>[
    // Featured (6, exact order)
    ThemePreset(
      id: 'nordic',
      name: 'Nordic',
      lightAccent: Color(0xFF6DAEE6),
      darkAccent: Color(0xFFA4D0F5),
      lightSecondary: Color(0xFFCEAC84),
      darkSecondary: Color(0xFFEAD1B1),
      lightCanvas: Color(0xFFF6F8FB),
      darkCanvas: Color(0xFF12151A),
      featured: true,
    ),
    ThemePreset(
      id: 'amber_glass',
      name: 'Amber Glass',
      lightAccent: Color(0xFFF0A151),
      darkAccent: Color(0xFFFFCB8E),
      lightCanvas: Color(0xFFFAF8F5),
      darkCanvas: Color(0xFF141416),
      featured: true,
    ),
    ThemePreset(
      id: 'sunset_milk',
      name: 'Sunset Milk',
      lightAccent: Color(0xFFF29B7B),
      darkAccent: Color(0xFFFFC4AC),
      lightSecondary: Color(0xFFA383DF),
      darkSecondary: Color(0xFFCBB3F5),
      lightCanvas: Color(0xFFFBF8F7),
      darkCanvas: Color(0xFF151315),
      featured: true,
    ),
    ThemePreset(
      id: 'slate_ink',
      name: 'Slate Ink',
      lightAccent: Color(0xFF7C90A6),
      darkAccent: Color(0xFFB3C4D6),
      lightCanvas: Color(0xFFF6F7F8),
      darkCanvas: Color(0xFF111315),
      featured: true,
    ),
    ThemePreset(
      id: 'glacier_mist',
      name: 'Glacier Mist',
      lightAccent: Color(0xFF6DAEE6),
      darkAccent: Color(0xFFA4D0F5),
      lightCanvas: Color(0xFFF6F8FB),
      darkCanvas: Color(0xFF12151A),
      featured: true,
    ),
    ThemePreset(
      id: 'sandstone',
      name: 'Sandstone',
      lightAccent: Color(0xFFCEAC84),
      darkAccent: Color(0xFFEAD1B1),
      lightCanvas: Color(0xFFF9F8F5),
      darkCanvas: Color(0xFF141413),
      featured: true,
    ),

    // More palettes (14, distinct hues & moods)
    ThemePreset(
      id: 'apricot_mist',
      name: 'Apricot Mist',
      lightAccent: Color(0xFFF29B7B),
      darkAccent: Color(0xFFFFC4AC),
      lightCanvas: Color(0xFFFBF8F6),
      darkCanvas: Color(0xFF151314),
    ),
    ThemePreset(
      id: 'buttercream',
      name: 'Buttercream',
      lightAccent: Color(0xFFEBC85B),
      darkAccent: Color(0xFFF7DE8A),
      lightCanvas: Color(0xFFFAF9F3),
      darkCanvas: Color(0xFF151411),
    ),
    ThemePreset(
      id: 'rose_quartz',
      name: 'Rose Quartz',
      lightAccent: Color(0xFFE58FA1),
      darkAccent: Color(0xFFF5B8C6),
      lightCanvas: Color(0xFFFAF7F8),
      darkCanvas: Color(0xFF161315),
    ),
    ThemePreset(
      id: 'fig_mist',
      name: 'Fig Mist',
      lightAccent: Color(0xFFBC8DA8),
      darkAccent: Color(0xFFDBB6CB),
      lightCanvas: Color(0xFFF9F7F9),
      darkCanvas: Color(0xFF151316),
    ),
    ThemePreset(
      id: 'matcha_milk',
      name: 'Matcha Milk',
      lightAccent: Color(0xFF6DB88B),
      darkAccent: Color(0xFF9EDBB7),
      lightCanvas: Color(0xFFF6F9F6),
      darkCanvas: Color(0xFF131614),
    ),
    ThemePreset(
      id: 'mint_sorbet',
      name: 'Mint Sorbet',
      lightAccent: Color(0xFF67C4A4),
      darkAccent: Color(0xFF9BE0C8),
      lightCanvas: Color(0xFFF5F9F7),
      darkCanvas: Color(0xFF121614),
    ),
    ThemePreset(
      id: 'pistachio',
      name: 'Pistachio',
      lightAccent: Color(0xFF9DC267),
      darkAccent: Color(0xFFC6E09C),
      lightCanvas: Color(0xFFF8F9F5),
      darkCanvas: Color(0xFF141612),
    ),
    ThemePreset(
      id: 'sea_glass',
      name: 'Sea Glass',
      lightAccent: Color(0xFF5EBCB2),
      darkAccent: Color(0xFF90DDD5),
      lightCanvas: Color(0xFFF5F9F8),
      darkCanvas: Color(0xFF121616),
    ),
    ThemePreset(
      id: 'periwinkle_fog',
      name: 'Periwinkle Fog',
      lightAccent: Color(0xFF8093E8),
      darkAccent: Color(0xFFB2BFFA),
      lightCanvas: Color(0xFFF7F7FC),
      darkCanvas: Color(0xFF13141B),
    ),
    ThemePreset(
      id: 'wisteria_haze',
      name: 'Wisteria Haze',
      lightAccent: Color(0xFFA383DF),
      darkAccent: Color(0xFFCBB3F5),
      lightCanvas: Color(0xFFF8F7FB),
      darkCanvas: Color(0xFF15131A),
    ),
    ThemePreset(
      id: 'opal',
      name: 'Opal',
      lightAccent: Color(0xFF8093E8),
      darkAccent: Color(0xFFB2BFFA),
      lightSecondary: Color(0xFFF29B7B),
      darkSecondary: Color(0xFFFFC4AC),
      lightCanvas: Color(0xFFF7F7FC),
      darkCanvas: Color(0xFF13141B),
    ),
    ThemePreset(
      id: 'kyoto',
      name: 'Kyoto',
      lightAccent: Color(0xFF6DB88B),
      darkAccent: Color(0xFF9EDBB7),
      lightSecondary: Color(0xFFEBC85B),
      darkSecondary: Color(0xFFF7DE8A),
      lightCanvas: Color(0xFFF6F9F6),
      darkCanvas: Color(0xFF131614),
    ),
    ThemePreset(
      id: 'sorbet',
      name: 'Sorbet',
      lightAccent: Color(0xFFA383DF),
      darkAccent: Color(0xFFCBB3F5),
      lightSecondary: Color(0xFF5EBCB2),
      darkSecondary: Color(0xFF90DDD5),
      lightCanvas: Color(0xFFF8F7FB),
      darkCanvas: Color(0xFF15131A),
    ),
    ThemePreset(
      id: 'dusk',
      name: 'Dusk',
      lightAccent: Color(0xFFE58FA1),
      darkAccent: Color(0xFFF5B8C6),
      lightSecondary: Color(0xFF7C90A6),
      darkSecondary: Color(0xFFB3C4D6),
      lightCanvas: Color(0xFFFAF7F8),
      darkCanvas: Color(0xFF161315),
    ),
  ];

  static final List<ThemePreset> featuredPresets =
      presets.where((p) => p.featured).toList(growable: false);

  static final List<ThemePreset> morePresets =
      presets.where((p) => !p.featured).toList(growable: false);

  static final Set<String> presetIds = <String>{
    for (final preset in presets) preset.id,
  };

  static final Map<String, ThemePreset> _presetMap = <String, ThemePreset>{
    for (final preset in presets) preset.id: preset,
  };

  static ThemePreset presetById(
    String? id, {
    CustomPaletteSpec? customPalette,
  }) {
    if (id == null) return presets.first;
    final normalized = id.trim().toLowerCase();
    if (normalized == customPresetId && customPalette != null) {
      return buildCustomPreset(customPalette);
    }
    return _presetMap[normalized] ?? presets.first;
  }

  // Brightness-aware helpers (default preset)
  static Color income(Brightness b) => b == Brightness.dark ? incomeDark : incomeLight;
  static Color incomeText(Brightness b) => b == Brightness.dark ? incomeTextDark : incomeTextLight;
  static Color incomeBg(Brightness b) => b == Brightness.dark ? incomeBgDark : incomeBgLight;
  static Color expense(Brightness b) => b == Brightness.dark ? expenseDark : expenseLight;
  static Color expenseText(Brightness b) => b == Brightness.dark ? expenseTextDark : expenseTextLight;
  static Color expenseBg(Brightness b) => b == Brightness.dark ? expenseBgDark : expenseBgLight;
  static Color transfer(Brightness b) => b == Brightness.dark ? transferDark : transferLight;
  static Color transferText(Brightness b) => b == Brightness.dark ? transferTextDark : transferTextLight;
  static Color transferBg(Brightness b) => b == Brightness.dark ? transferBgDark : transferBgLight;
  static Color warning(Brightness b) => b == Brightness.dark ? warningDark : warningLight;
  static Color warningText(Brightness b) => b == Brightness.dark ? warningTextDark : warningTextLight;
  static Color warningBg(Brightness b) => b == Brightness.dark ? warningBgDark : warningBgLight;
  static Color error(Brightness b) => b == Brightness.dark ? errorDark : errorLight;
  static Color textPrimary(Brightness b) => b == Brightness.dark ? textPrimaryDark : textPrimaryLight;
  static Color textSecondary(Brightness b) => b == Brightness.dark ? textSecondaryDark : textSecondaryLight;
  static Color textTertiary(Brightness b) => b == Brightness.dark ? textTertiaryDark : textTertiaryLight;
  static Color surface(Brightness b) => b == Brightness.dark ? surfaceDark : surfaceLight;
  static Color surfaceMuted(Brightness b) => b == Brightness.dark ? surfaceMutedDark : surfaceMutedLight;
  static Color border(Brightness b) => b == Brightness.dark ? borderDark : borderLight;
  static Color background(Brightness b) => b == Brightness.dark ? bgDark : bgLight;
  static Color accent(Brightness b) => b == Brightness.dark ? amberPrimaryLight : amberPrimary;
  static Color accentContainer(Brightness b) => b == Brightness.dark ? amberContainerDark : amberContainerLight;
  static Color onAccentContainer(Brightness b) => b == Brightness.dark ? onAmberContainerDark : onAmberContainerLight;
}
