import 'package:amberfly/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic Amberfly design tokens attached via [ThemeExtension].
@immutable
class AmberflyThemeExtension extends ThemeExtension<AmberflyThemeExtension> {
  const AmberflyThemeExtension({
    required this.bg,
    required this.surface,
    required this.raisedSurface,
    required this.border,
    required this.accent,
    required this.income,
    required this.incomeBg,
    required this.expense,
    required this.expenseBg,
    required this.transfer,
    required this.transferBg,
    required this.pending,
    required this.pendingBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    this.secondary = AppColors.transferLight,
    this.onAccent = AppColors.onPastelInk,
    this.accentContainer = AppColors.amberContainerLight,
    this.onAccentContainer = AppColors.onAmberContainerLight,
    this.accentText = AppColors.onAmberContainerLight,
    this.incomeText = AppColors.incomeTextLight,
    this.expenseText = AppColors.expenseTextLight,
    this.transferText = AppColors.transferTextLight,
    this.pendingText = AppColors.warningTextLight,
  });

  final Color bg;
  final Color surface;
  final Color raisedSurface;
  final Color border;
  final Color accent;
  final Color income;
  final Color incomeBg;
  final Color expense;
  final Color expenseBg;
  final Color transfer;
  final Color transferBg;
  final Color pending;
  final Color pendingBg;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color secondary;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;
  final Color accentText;
  final Color incomeText;
  final Color expenseText;
  final Color transferText;
  final Color pendingText;

  static Color _ensureOnBoth(
    Color base,
    Color bg,
    Color container, {
    required bool isDark,
  }) {
    final onBg = AppColors.ensureContrast(base, bg, lighten: isDark);
    return AppColors.ensureContrast(onBg, container, lighten: isDark);
  }

  static AmberflyThemeExtension fromPreset(
    ThemePreset preset,
    Brightness brightness,
  ) {
    final isDark = brightness == Brightness.dark;
    final bg = preset.canvasFor(brightness);
    final accentContainer = preset.accentContainerFor(brightness);
    final incomeBase = isDark ? AppColors.incomeTextDark : AppColors.incomeTextLight;
    final expenseBase = isDark ? AppColors.expenseTextDark : AppColors.expenseTextLight;
    final transferBase = isDark ? AppColors.transferTextDark : AppColors.transferTextLight;
    final pendingBase = isDark ? AppColors.warningTextDark : AppColors.warningTextLight;
    return AmberflyThemeExtension(
      bg: bg,
      surface: preset.surfaceFor(brightness),
      raisedSurface: preset.raisedSurfaceFor(brightness),
      border: preset.borderFor(brightness),
      accent: preset.accentFor(brightness),
      income: isDark ? AppColors.incomeDark : AppColors.incomeLight,
      incomeBg: isDark ? AppColors.incomeBgDark : AppColors.incomeBgLight,
      expense: isDark ? AppColors.expenseDark : AppColors.expenseLight,
      expenseBg: isDark ? AppColors.expenseBgDark : AppColors.expenseBgLight,
      transfer: isDark ? AppColors.transferDark : AppColors.transferLight,
      transferBg: isDark ? AppColors.transferBgDark : AppColors.transferBgLight,
      pending: isDark ? AppColors.warningDark : AppColors.warningLight,
      pendingBg: isDark ? AppColors.warningBgDark : AppColors.warningBgLight,
      textPrimary: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
      textSecondary: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
      textTertiary: isDark ? AppColors.textTertiaryDark : AppColors.textTertiaryLight,
      secondary: preset.secondaryFor(brightness),
      onAccent: preset.onAccentFor(brightness),
      accentContainer: accentContainer,
      onAccentContainer: preset.onAccentContainerFor(brightness),
      accentText: preset.accentTextFor(brightness),
      incomeText: _ensureOnBoth(incomeBase, bg, accentContainer, isDark: isDark),
      expenseText: _ensureOnBoth(expenseBase, bg, accentContainer, isDark: isDark),
      transferText: _ensureOnBoth(transferBase, bg, accentContainer, isDark: isDark),
      pendingText: _ensureOnBoth(pendingBase, bg, accentContainer, isDark: isDark),
    );
  }

  static const AmberflyThemeExtension light = AmberflyThemeExtension(
    bg: AppColors.bgLight,
    surface: AppColors.surfaceLight,
    raisedSurface: AppColors.surfaceMutedLight,
    border: AppColors.borderLight,
    accent: AppColors.amberPrimary,
    income: AppColors.incomeLight,
    incomeBg: AppColors.incomeBgLight,
    expense: AppColors.expenseLight,
    expenseBg: AppColors.expenseBgLight,
    transfer: AppColors.transferLight,
    transferBg: AppColors.transferBgLight,
    pending: AppColors.warningLight,
    pendingBg: AppColors.warningBgLight,
    textPrimary: AppColors.textPrimaryLight,
    textSecondary: AppColors.textSecondaryLight,
    textTertiary: AppColors.textTertiaryLight,
    secondary: AppColors.transferLight,
    onAccent: AppColors.onAmberPrimaryLight,
    accentContainer: AppColors.amberContainerLight,
    onAccentContainer: AppColors.onAmberContainerLight,
    accentText: AppColors.onAmberContainerLight,
    incomeText: AppColors.incomeTextLight,
    expenseText: AppColors.expenseTextLight,
    transferText: AppColors.transferTextLight,
    pendingText: AppColors.warningTextLight,
  );

  static const AmberflyThemeExtension dark = AmberflyThemeExtension(
    bg: AppColors.bgDark,
    surface: AppColors.surfaceDark,
    raisedSurface: AppColors.surfaceMutedDark,
    border: AppColors.borderDark,
    accent: AppColors.amberPrimaryLight,
    income: AppColors.incomeDark,
    incomeBg: AppColors.incomeBgDark,
    expense: AppColors.expenseDark,
    expenseBg: AppColors.expenseBgDark,
    transfer: AppColors.transferDark,
    transferBg: AppColors.transferBgDark,
    pending: AppColors.warningDark,
    pendingBg: AppColors.warningBgDark,
    textPrimary: AppColors.textPrimaryDark,
    textSecondary: AppColors.textSecondaryDark,
    textTertiary: AppColors.textTertiaryDark,
    secondary: AppColors.transferDark,
    onAccent: AppColors.onAmberPrimaryDark,
    accentContainer: AppColors.amberContainerDark,
    onAccentContainer: AppColors.onAmberContainerDark,
    accentText: AppColors.onAmberContainerDark,
    incomeText: AppColors.incomeTextDark,
    expenseText: AppColors.expenseTextDark,
    transferText: AppColors.transferTextDark,
    pendingText: AppColors.warningTextDark,
  );

  static AmberflyThemeExtension of(BuildContext context) {
    final ext = Theme.of(context).extension<AmberflyThemeExtension>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  AmberflyThemeExtension copyWith({
    Color? bg,
    Color? surface,
    Color? raisedSurface,
    Color? border,
    Color? accent,
    Color? income,
    Color? incomeBg,
    Color? expense,
    Color? expenseBg,
    Color? transfer,
    Color? transferBg,
    Color? pending,
    Color? pendingBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? secondary,
    Color? onAccent,
    Color? accentContainer,
    Color? onAccentContainer,
    Color? accentText,
    Color? incomeText,
    Color? expenseText,
    Color? transferText,
    Color? pendingText,
  }) {
    return AmberflyThemeExtension(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      raisedSurface: raisedSurface ?? this.raisedSurface,
      border: border ?? this.border,
      accent: accent ?? this.accent,
      income: income ?? this.income,
      incomeBg: incomeBg ?? this.incomeBg,
      expense: expense ?? this.expense,
      expenseBg: expenseBg ?? this.expenseBg,
      transfer: transfer ?? this.transfer,
      transferBg: transferBg ?? this.transferBg,
      pending: pending ?? this.pending,
      pendingBg: pendingBg ?? this.pendingBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      secondary: secondary ?? this.secondary,
      onAccent: onAccent ?? this.onAccent,
      accentContainer: accentContainer ?? this.accentContainer,
      onAccentContainer: onAccentContainer ?? this.onAccentContainer,
      accentText: accentText ?? this.accentText,
      incomeText: incomeText ?? this.incomeText,
      expenseText: expenseText ?? this.expenseText,
      transferText: transferText ?? this.transferText,
      pendingText: pendingText ?? this.pendingText,
    );
  }

  @override
  AmberflyThemeExtension lerp(covariant AmberflyThemeExtension? other, double t) {
    if (other == null) return this;
    return AmberflyThemeExtension(
      bg: Color.lerp(bg, other.bg, t) ?? bg,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      raisedSurface: Color.lerp(raisedSurface, other.raisedSurface, t) ?? raisedSurface,
      border: Color.lerp(border, other.border, t) ?? border,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      income: Color.lerp(income, other.income, t) ?? income,
      incomeBg: Color.lerp(incomeBg, other.incomeBg, t) ?? incomeBg,
      expense: Color.lerp(expense, other.expense, t) ?? expense,
      expenseBg: Color.lerp(expenseBg, other.expenseBg, t) ?? expenseBg,
      transfer: Color.lerp(transfer, other.transfer, t) ?? transfer,
      transferBg: Color.lerp(transferBg, other.transferBg, t) ?? transferBg,
      pending: Color.lerp(pending, other.pending, t) ?? pending,
      pendingBg: Color.lerp(pendingBg, other.pendingBg, t) ?? pendingBg,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t) ?? textTertiary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
      accentContainer: Color.lerp(accentContainer, other.accentContainer, t) ?? accentContainer,
      onAccentContainer: Color.lerp(onAccentContainer, other.onAccentContainer, t) ?? onAccentContainer,
      accentText: Color.lerp(accentText, other.accentText, t) ?? accentText,
      incomeText: Color.lerp(incomeText, other.incomeText, t) ?? incomeText,
      expenseText: Color.lerp(expenseText, other.expenseText, t) ?? expenseText,
      transferText: Color.lerp(transferText, other.transferText, t) ?? transferText,
      pendingText: Color.lerp(pendingText, other.pendingText, t) ?? pendingText,
    );
  }
}
