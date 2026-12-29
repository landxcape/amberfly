part of 'palette_screen.dart';

/// Pinned miniature Amberfly mock driven directly by [preset] (no nested
/// `RefractGlass` / `BackdropFilter` so slider drags stay 120Hz).
class _LiveStageCard extends StatelessWidget {
  const _LiveStageCard({
    required this.preset,
    required this.brightness,
    required this.isPreviewing,
    required this.heroAmount,
    required this.deltaAmount,
  });

  final ThemePreset preset;
  final Brightness brightness;
  final bool isPreviewing;
  final String heroAmount;
  final String deltaAmount;

  @override
  Widget build(BuildContext context) {
    final isDark = brightness == Brightness.dark;
    final bg = preset.canvasFor(brightness);
    final surface = preset.surfaceFor(brightness);
    final raised = preset.raisedSurfaceFor(brightness);
    final border = preset.borderFor(brightness);
    final accent = preset.accentFor(brightness);
    final onAccent = preset.onAccentFor(brightness);
    final accentContainer = preset.accentContainerFor(brightness);
    final accentText = preset.accentTextFor(brightness);
    final secondary = preset.isDuo ? preset.secondaryFor(brightness) : accent;
    final textPrimary = AppColors.textPrimary(brightness);
    final textSecondary = AppColors.textSecondary(brightness);
    final income = isDark ? AppColors.incomeDark : AppColors.incomeLight;
    final expense = isDark ? AppColors.expenseDark : AppColors.expenseLight;
    final textTheme = Theme.of(context).textTheme;

    return GrainSurface(
      color: bg,
      borderRadius: AppRadius.br20,
      borderSide: BorderSide(
        color: border,
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _MiniDot(color: accent),
              if (preset.isDuo) ...[
                const SizedBox(width: AppSpacing.s4),
                _MiniDot(color: secondary),
              ],
              const SizedBox(width: AppSpacing.s6),
              Text(
                'Amberfly',
                style: textTheme.labelMedium?.copyWith(color: textPrimary),
              ),
              const Spacer(),
              if (isPreviewing)
                Flexible(
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: accentContainer,
                      shape: const StadiumBorder(),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s8,
                        vertical: 2,
                      ),
                      child: Text(
                        'settings.palette_previewing'.tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelSmall?.copyWith(
                          color: accentText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s8),
          Row(
            children: [
              Text(
                heroAmount,
                style: AppTextTheme.tabular(
                  textTheme.titleLarge?.copyWith(color: textPrimary) ??
                      const TextStyle(),
                ),
              ),
              const Spacer(),
              _MiniDot(color: income),
              const SizedBox(width: AppSpacing.s4),
              _MiniDot(color: expense),
            ],
          ),
          const SizedBox(height: AppSpacing.s8),
          DecoratedBox(
            decoration: ShapeDecoration(
              color: surface,
              shape: RoundedSuperellipseBorder(
                borderRadius: AppRadius.br12,
                side: BorderSide(
                  color: border.withValues(alpha: 0.6),
                  width: AppSpacing.hairlineBorder,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s8,
                vertical: AppSpacing.s6,
              ),
              child: Row(
                children: [
                  DecoratedBox(
                    decoration: ShapeDecoration(
                      color: preset.isDuo
                          ? Color.lerp(surface, secondary, isDark ? 0.24 : 0.22)!
                          : accentContainer,
                      shape: const RoundedSuperellipseBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                    ),
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: Icon(
                        Icons.coffee_rounded,
                        size: 13,
                        color: preset.isDuo
                            ? AppColors.ensureContrast(
                                secondary,
                                surface,
                                lighten: isDark,
                              )
                            : accentText,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: Text(
                      preset.id == AppColors.customPresetId
                          ? 'settings.palette_custom_name'.tr()
                          : preset.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        color: textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Flexible(
                    child: Text(
                      deltaAmount,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextTheme.tabular(
                        textTheme.labelSmall?.copyWith(
                              color: accentText,
                              fontWeight: FontWeight.w600,
                            ) ??
                            const TextStyle(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
          Row(
            children: [
              Expanded(
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: raised,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Row(
                      children: [
                        Expanded(
                          child: DecoratedBox(
                            decoration: ShapeDecoration(
                              color: accentContainer,
                              shape: const RoundedSuperellipseBorder(
                                borderRadius: BorderRadius.all(Radius.circular(9)),
                              ),
                            ),
                            child: SizedBox(
                              height: 20,
                              child: Icon(
                                Icons.receipt_long_rounded,
                                size: 12,
                                color: accentText,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Icon(
                            Icons.bar_chart_rounded,
                            size: 12,
                            color: textSecondary,
                          ),
                        ),
                        Expanded(
                          child: Icon(
                            Icons.account_balance_wallet_rounded,
                            size: 12,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: accent,
                  shape: const RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.all(Radius.circular(9)),
                  ),
                ),
                child: SizedBox(
                  width: 26,
                  height: 26,
                  child: Icon(Icons.add_rounded, size: 15, color: onAccent),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StudioTabSwitch extends StatelessWidget {
  const _StudioTabSwitch({
    required this.selectedIndex,
    required this.onChanged,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final duration = AppMotion.durationFor(context, AppMotion.quick);
    final labels = [
      'settings.palette_tab_presets'.tr(),
      'settings.palette_tab_custom'.tr(),
    ];

    return RefractGlass.chrome(
      color: palette.bg,
      borderRadius: const BorderRadius.all(Radius.circular(18)),
      padding: const EdgeInsets.all(AppSpacing.s4),
      showShadow: false,
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: i == selectedIndex,
                child: InkWell(
                  customBorder: const RoundedSuperellipseBorder(
                    borderRadius: AppRadius.br12,
                  ),
                  onTap: () => onChanged(i),
                  child: AnimatedContainer(
                    duration: duration,
                    curve: AppMotion.curve,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: i == selectedIndex
                          ? palette.accent.withValues(
                              alpha: isDark ? 0.22 : 0.20,
                            )
                          : AppColors.transparent,
                      shape: const RoundedSuperellipseBorder(
                        borderRadius: AppRadius.br12,
                      ),
                    ),
                    child: Text(
                      labels[i],
                      style: textTheme.labelMedium?.copyWith(
                        color: i == selectedIndex
                            ? (isDark ? palette.textPrimary : palette.accentText)
                            : palette.textSecondary,
                        fontWeight: i == selectedIndex
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MiniDot extends StatelessWidget {
  const _MiniDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 10,
      height: 10,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: color,
          shape: const RoundedSuperellipseBorder(
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
        ),
      ),
    );
  }
}
