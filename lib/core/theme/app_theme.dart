import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  const AppTheme._();

  static ({String presetId, CustomPaletteSpec? customPalette, ThemeData theme})?
      _lightCache;
  static ({String presetId, CustomPaletteSpec? customPalette, ThemeData theme})?
      _darkCache;

  static ThemeData get light => lightFor(AppColors.defaultPresetId);
  static ThemeData get dark => darkFor(AppColors.defaultPresetId);

  static ThemeData lightFor(
    String presetId, {
    CustomPaletteSpec? customPalette,
  }) =>
      _cached(Brightness.light, presetId, customPalette);

  static ThemeData darkFor(
    String presetId, {
    CustomPaletteSpec? customPalette,
  }) =>
      _cached(Brightness.dark, presetId, customPalette);

  static ThemeData _cached(
    Brightness brightness,
    String presetId,
    CustomPaletteSpec? customPalette,
  ) {
    final normalizedPreset = presetId.trim().toLowerCase();
    final effectiveCustom =
        normalizedPreset == AppColors.customPresetId ? customPalette : null;
    final slot = brightness == Brightness.dark ? _darkCache : _lightCache;
    if (slot != null &&
        slot.presetId == normalizedPreset &&
        slot.customPalette == effectiveCustom) {
      return slot.theme;
    }
    final built = _build(
      brightness,
      AppColors.presetById(normalizedPreset, customPalette: effectiveCustom),
    );
    final entry = (
      presetId: normalizedPreset,
      customPalette: effectiveCustom,
      theme: built,
    );
    if (brightness == Brightness.dark) {
      _darkCache = entry;
    } else {
      _lightCache = entry;
    }
    return built;
  }

  static ThemeData _build(Brightness brightness, ThemePreset preset) {
    final isDark = brightness == Brightness.dark;
    final bg = preset.canvasFor(brightness);
    final surface = preset.surfaceFor(brightness);
    final raised = preset.raisedSurfaceFor(brightness);
    final border = preset.borderFor(brightness);
    final textPrimary = AppColors.textPrimary(brightness);
    final textSecondary = AppColors.textSecondary(brightness);
    final primary = preset.accentFor(brightness);
    final onPrimary = preset.onAccentFor(brightness);
    final primaryContainer = preset.accentContainerFor(brightness);
    final onPrimaryContainer = preset.onAccentContainerFor(brightness);
    final accentText = preset.accentTextFor(brightness);
    final secondary = preset.secondaryFor(brightness);
    final onSecondary = preset.isDuo ? AppColors.onPastelInk : (isDark ? bg : AppColors.surfaceLight);
    final secondaryContainer = preset.isDuo
        ? Color.lerp(surface, secondary, isDark ? 0.18 : 0.16)!
        : AppColors.transferBg(brightness);
    final onSecondaryContainer = preset.isDuo
        ? (isDark ? secondary : Color.lerp(secondary, AppColors.textPrimaryLight, 0.50)!)
        : AppColors.transfer(brightness);
    final error = AppColors.error(brightness);

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      error: error,
      onError: AppColors.onPastelInk,
      errorContainer: AppColors.expenseBg(brightness),
      onErrorContainer: isDark ? error : Color.lerp(error, AppColors.textPrimaryLight, 0.45)!,
      surface: surface,
      onSurface: textPrimary,
      onSurfaceVariant: textSecondary,
      outline: border,
      outlineVariant: raised,
    );

    final textTheme = isDark ? AppTextTheme.dark : AppTextTheme.light;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      textTheme: textTheme,
      extensions: [
        AmberflyThemeExtension.fromPreset(preset, brightness),
      ],
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: AppColors.transparent,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        indicatorColor: primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: selected ? textPrimary : textSecondary,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? primary : textSecondary,
            size: AppSpacing.iconMd,
          );
        }),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br16),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadius.br16,
          side: BorderSide(color: border, width: AppSpacing.hairlineBorder),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: border,
        thickness: AppSpacing.hairlineBorder,
        space: AppSpacing.hairlineBorder,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: raised,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s12,
        ),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.br12,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.br12,
          borderSide: BorderSide(color: border, width: AppSpacing.hairlineBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.br12,
          borderSide: BorderSide(color: primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.br12,
          borderSide: BorderSide(color: error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.br12,
          borderSide: BorderSide(color: error, width: 2.0),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: textSecondary),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.s12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          backgroundColor: primary,
          foregroundColor: onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.s12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accentText,
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          side: BorderSide(color: border, width: AppSpacing.hairlineBorder),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16, vertical: AppSpacing.s12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accentText,
          minimumSize: const Size(AppSpacing.minTouchTarget, AppSpacing.minTouchTarget),
          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
        side: BorderSide(color: border, width: AppSpacing.hairlineBorder),
        backgroundColor: surface,
        selectedColor: primaryContainer,
        checkmarkColor: onPrimaryContainer,
        labelStyle: textTheme.labelMedium?.copyWith(color: textPrimary),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: onPrimaryContainer,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12, vertical: AppSpacing.s8),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        surfaceTintColor: AppColors.transparent,
        shape: Border(),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: raised,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadius.br24,
          side: BorderSide(
            color: border.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
          side: BorderSide(color: border, width: AppSpacing.hairlineBorder),
        ),
        backgroundColor: raised,
        contentTextStyle: textTheme.bodySmall?.copyWith(color: textPrimary),
        actionTextColor: accentText,
      ),
    );
  }
}
