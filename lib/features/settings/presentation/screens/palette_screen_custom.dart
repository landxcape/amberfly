part of 'palette_screen.dart';

class _CustomPaletteTab extends StatelessWidget {
  const _CustomPaletteTab({
    required this.spec,
    required this.previewPreset,
    required this.brightness,
    required this.isSelected,
    required this.isSaving,
    required this.onChanged,
    required this.onSeedFromActive,
    required this.onApply,
  });

  final CustomPaletteSpec spec;
  final ThemePreset previewPreset;
  final Brightness brightness;
  final bool isSelected;
  final bool isSaving;
  final ValueChanged<CustomPaletteSpec> onChanged;
  final VoidCallback onSeedFromActive;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final modeLabel = brightness == Brightness.dark
        ? 'settings.palette_dark'.tr()
        : 'settings.palette_light'.tr();

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br20,
      borderSide: BorderSide(
        color: isSelected
            ? palette.accent
            : palette.border.withValues(alpha: 0.45),
        width: isSelected ? 1.5 : AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment<bool>(
                      value: false,
                      label: Text('settings.palette_single'.tr()),
                    ),
                    ButtonSegment<bool>(
                      value: true,
                      label: Text('settings.palette_duo'.tr()),
                    ),
                  ],
                  selected: <bool>{spec.isDuo},
                  onSelectionChanged: isSaving
                      ? null
                      : (selected) {
                          if (selected.isNotEmpty) {
                            onChanged(spec.copyWith(isDuo: selected.first));
                          }
                        },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s12),
          _HueSliderRow(
            label: 'settings.palette_hue'.tr(),
            value: spec.hue,
            saturation: spec.saturation,
            onChanged: isSaving ? null : (v) => onChanged(spec.copyWith(hue: v)),
          ),
          const SizedBox(height: AppSpacing.s4),
          _SaturationSliderRow(
            label: 'settings.palette_saturation'.tr(),
            value: spec.saturation,
            hue: spec.hue,
            onChanged:
                isSaving ? null : (v) => onChanged(spec.copyWith(saturation: v)),
          ),
          if (spec.isDuo) ...[
            const SizedBox(height: AppSpacing.s8),
            _HueSliderRow(
              label: 'settings.palette_secondary_hue'.tr(),
              value: spec.secondaryHue,
              saturation: spec.secondarySaturation,
              onChanged: isSaving
                  ? null
                  : (v) => onChanged(spec.copyWith(secondaryHue: v)),
            ),
            const SizedBox(height: AppSpacing.s4),
            _SaturationSliderRow(
              label: 'settings.palette_secondary_saturation'.tr(),
              value: spec.secondarySaturation,
              hue: spec.secondaryHue,
              onChanged: isSaving
                  ? null
                  : (v) => onChanged(spec.copyWith(secondarySaturation: v)),
            ),
          ],
          const SizedBox(height: AppSpacing.s8),
          _ShadeStripWithHex(
            label: modeLabel,
            preset: previewPreset,
            brightness: brightness,
          ),
          const SizedBox(height: AppSpacing.s12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isSaving ? null : onSeedFromActive,
                  child: Text(
                    'settings.palette_seed_active'.tr(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: FilledButton(
                  onPressed: isSaving ? null : onApply,
                  child: Text(
                    'settings.palette_apply'.tr(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HueSliderRow extends StatelessWidget {
  const _HueSliderRow({
    required this.label,
    required this.value,
    required this.saturation,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double saturation;
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final rainbow = <Color>[
      for (var h = 0.0; h <= 360.0; h += 60.0)
        HSLColor.fromAHSL(1.0, h % 360.0, saturation, 0.72).toColor(),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: AppSpacing.s8),
            Text(
              '${value.round()}°',
              style: AppTextTheme.tabular(
                textTheme.labelSmall?.copyWith(color: palette.textPrimary) ??
                    const TextStyle(),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 36,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
                child: SizedBox(
                  height: 10,
                  width: double.infinity,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      gradient: LinearGradient(colors: rainbow),
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: AppColors.transparent,
                  inactiveTrackColor: AppColors.transparent,
                  thumbColor: HSLColor.fromAHSL(1.0, value, saturation, 0.72)
                      .toColor(),
                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
                ),
                child: Slider(
                  value: value.clamp(0.0, 360.0),
                  min: 0.0,
                  max: 360.0,
                  onChanged: onChanged,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SaturationSliderRow extends StatelessWidget {
  const _SaturationSliderRow({
    required this.label,
    required this.value,
    required this.hue,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double hue;
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final activeColor = HSLColor.fromAHSL(1.0, hue, value, 0.70).toColor();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: AppSpacing.s8),
            Text(
              '${(value * 100).round()}%',
              style: AppTextTheme.tabular(
                textTheme.labelSmall?.copyWith(color: palette.textPrimary) ??
                    const TextStyle(),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 36,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: activeColor,
              thumbColor: activeColor,
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
            ),
            child: Slider(
              value: value.clamp(
                CustomPaletteSpec.minSaturation,
                CustomPaletteSpec.maxSaturation,
              ),
              min: CustomPaletteSpec.minSaturation,
              max: CustomPaletteSpec.maxSaturation,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _ShadeStripWithHex extends StatelessWidget {
  const _ShadeStripWithHex({
    required this.label,
    required this.preset,
    required this.brightness,
  });

  final String label;
  final ThemePreset preset;
  final Brightness brightness;

  String _hex(Color c) {
    final argb = c.toARGB32();
    return '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final palette = AmberflyThemeExtension.of(context);
    final accent = preset.accentFor(brightness);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelSmall,
              ),
            ),
            const SizedBox(width: AppSpacing.s8),
            Text(
              _hex(accent),
              style: AppTextTheme.tabular(
                textTheme.labelSmall?.copyWith(color: palette.textTertiary) ??
                    const TextStyle(),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s4),
        _PaletteShadeStrip(preset: preset, brightness: brightness),
      ],
    );
  }
}

class _PaletteShadeStrip extends StatelessWidget {
  const _PaletteShadeStrip({
    required this.preset,
    required this.brightness,
  });

  final ThemePreset preset;
  final Brightness brightness;

  @override
  Widget build(BuildContext context) {
    final swatches = <Color>[
      preset.canvasFor(brightness),
      preset.accentContainerFor(brightness),
      preset.accentFor(brightness),
      preset.isDuo
          ? preset.secondaryFor(brightness)
          : preset.accentTextFor(brightness),
    ];

    return ClipPath(
      clipper: const ShapeBorderClipper(
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(7)),
        ),
      ),
      child: SizedBox(
        height: 16,
        child: Row(
          children: [
            for (final c in swatches) Expanded(child: ColoredBox(color: c)),
          ],
        ),
      ),
    );
  }
}
