part of 'palette_screen.dart';

class _PresetGridTile extends StatelessWidget {
  const _PresetGridTile({
    required this.preset,
    required this.isSelected,
    required this.enabled,
    required this.deltaAmount,
    required this.onTap,
  });

  final ThemePreset preset;
  final bool isSelected;
  final bool enabled;
  final String deltaAmount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final brightness = Theme.of(context).brightness;
    final modeLabel = brightness == Brightness.dark
        ? 'settings.palette_dark'.tr()
        : 'settings.palette_light'.tr();

    return Semantics(
      button: true,
      selected: isSelected,
      label: preset.name,
      child: InkWell(
        customBorder: const RoundedSuperellipseBorder(
          borderRadius: AppRadius.br16,
        ),
        onTap: enabled ? onTap : null,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: palette.surface,
            shape: RoundedSuperellipseBorder(
              borderRadius: AppRadius.br16,
              side: BorderSide(
                color: isSelected
                    ? palette.accent
                    : palette.border.withValues(alpha: 0.45),
                width: isSelected ? 1.5 : AppSpacing.hairlineBorder,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.s8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        preset.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s4),
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: DecoratedBox(
                        decoration: ShapeDecoration(
                          color: isSelected
                              ? palette.accent
                              : AppColors.transparent,
                          shape: RoundedSuperellipseBorder(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(7)),
                            side: BorderSide(
                              color:
                                  isSelected ? palette.accent : palette.border,
                              width:
                                  isSelected ? 0.0 : AppSpacing.hairlineBorder,
                            ),
                          ),
                        ),
                        child: isSelected
                            ? Icon(
                                Icons.check_rounded,
                                size: 14,
                                color: palette.onAccent,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                Expanded(
                  child: RepaintBoundary(
                    child: _ModePreviewTile(
                      preset: preset,
                      brightness: brightness,
                      label: modeLabel,
                      deltaAmount: deltaAmount,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModePreviewTile extends StatelessWidget {
  const _ModePreviewTile({
    required this.preset,
    required this.brightness,
    required this.label,
    required this.deltaAmount,
  });

  final ThemePreset preset;
  final Brightness brightness;
  final String label;
  final String deltaAmount;

  @override
  Widget build(BuildContext context) {
    final bg = preset.canvasFor(brightness);
    final container = preset.accentContainerFor(brightness);
    final accent = preset.accentFor(brightness);
    final onAccent = preset.onAccentFor(brightness);
    final accentText = preset.accentTextFor(brightness);
    final border = preset.borderFor(brightness);
    final secondary = preset.isDuo ? preset.secondaryFor(brightness) : null;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: bg,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadius.br16,
          side: BorderSide(
            color: border,
            width: AppSpacing.hairlineBorder,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(color: accentText),
                  ),
                ),
                const SizedBox(width: AppSpacing.s4),
                if (secondary != null) ...[
                  _MiniDot(color: secondary),
                  const SizedBox(width: AppSpacing.s4),
                ],
                _MiniDot(color: accent),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            DecoratedBox(
              decoration: ShapeDecoration(
                color: container,
                shape: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s8,
                  vertical: AppSpacing.s6,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        deltaAmount,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextTheme.tabular(
                          textTheme.labelMedium?.copyWith(color: accentText) ??
                              const TextStyle(),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s4),
                    DecoratedBox(
                      decoration: ShapeDecoration(
                        color: accent,
                        shape: const RoundedSuperellipseBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                      ),
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: Icon(Icons.add_rounded, size: 14, color: onAccent),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
