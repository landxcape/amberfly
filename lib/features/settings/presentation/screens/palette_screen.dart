import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refract_glass/refract_glass.dart';

part 'palette_screen_custom.dart';
part 'palette_screen_presets.dart';
part 'palette_screen_preview.dart';

/// Theme Studio: pinned Live Stage preview + `Presets | Custom` switcher
/// keeping live pastel slider previews visible at 60–120fps without DB churn.
class PaletteScreen extends StatelessWidget {
  const PaletteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final mediaPadding = MediaQuery.paddingOf(context);
    final topInset = mediaPadding.top;
    final bottomInset = mediaPadding.bottom;

    final header = Row(
      children: [
        const Padding(
          padding: EdgeInsets.only(left: AppSpacing.s4),
          child: BackButton(),
        ),
        Expanded(
          child: ScrollingPageHeader(title: 'settings.palette_title'.tr()),
        ),
      ],
    );

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocConsumer<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) {
          if (current is! SettingsLoaded) return false;
          if (previous is! SettingsLoaded) {
            return current.feedbackKey != null || current.errorMessage != null;
          }
          return current.feedbackKey != previous.feedbackKey ||
              current.errorMessage != previous.errorMessage;
        },
        listener: (context, state) {
          if (state is! SettingsLoaded) return;
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        builder: (context, state) => switch (state) {
          SettingsInitial() || SettingsLoading() => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: DelayedLoadingView(
                      semanticLabel: 'common.loading'.tr(),
                    ),
                  ),
                ],
              ),
            ),
          SettingsError(:final message) => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: ErrorStateView(
                      title: 'common.error_title'.tr(),
                      message: message,
                      retryLabel: 'common.retry'.tr(),
                      onRetry: () => context
                          .read<SettingsBloc>()
                          .add(const SettingsEvent.started()),
                    ),
                  ),
                ],
              ),
            ),
          SettingsLoaded(:final settings, :final isSaving) => _ThemeStudioBody(
              header: header,
              topInset: topInset,
              bottomInset: bottomInset,
              selectedPresetId: settings.themePreset,
              initialCustomJson: settings.customPaletteJson,
              previewHeroAmount: MoneyUtils.format(
                _scalePreview(12480, settings.primaryCurrencyDecimals),
                currencyCode: settings.primaryCurrencyCode,
                currencySymbol: settings.primaryCurrencySymbol,
                decimalPlaces: settings.primaryCurrencyDecimals,
              ),
              previewDeltaAmount: MoneyUtils.format(
                _scalePreview(1240, settings.primaryCurrencyDecimals),
                currencyCode: settings.primaryCurrencyCode,
                currencySymbol: settings.primaryCurrencySymbol,
                decimalPlaces: settings.primaryCurrencyDecimals,
                showSign: true,
              ),
              isSaving: isSaving,
              onSelectPreset: (presetId) => context
                  .read<SettingsBloc>()
                  .add(SettingsEvent.themePresetChanged(presetId)),
              onApplyCustom: (json) => context
                  .read<SettingsBloc>()
                  .add(SettingsEvent.customPaletteApplied(json)),
            ),
        },
      ),
    );
  }
}

class _ThemeStudioBody extends StatefulWidget {
  const _ThemeStudioBody({
    required this.header,
    required this.topInset,
    required this.bottomInset,
    required this.selectedPresetId,
    required this.initialCustomJson,
    required this.previewHeroAmount,
    required this.previewDeltaAmount,
    required this.isSaving,
    required this.onSelectPreset,
    required this.onApplyCustom,
  });

  final Widget header;
  final double topInset;
  final double bottomInset;
  final String selectedPresetId;
  final String? initialCustomJson;
  final String previewHeroAmount;
  final String previewDeltaAmount;
  final bool isSaving;
  final ValueChanged<String> onSelectPreset;
  final ValueChanged<String> onApplyCustom;

  @override
  State<_ThemeStudioBody> createState() => _ThemeStudioBodyState();
}

class _ThemeStudioBodyState extends State<_ThemeStudioBody> {
  late final ValueNotifier<int> _tab;
  late final ValueNotifier<CustomPaletteSpec> _draft;

  @override
  void initState() {
    super.initState();
    _tab = ValueNotifier<int>(
      widget.selectedPresetId == AppColors.customPresetId ? 1 : 0,
    );
    _draft = ValueNotifier<CustomPaletteSpec>(
      CustomPaletteSpec.tryDecode(widget.initialCustomJson) ??
          CustomPaletteSpec.fallback,
    );
  }

  @override
  void dispose() {
    _tab.dispose();
    _draft.dispose();
    super.dispose();
  }

  CustomPaletteSpec _specFromPreset(ThemePreset preset, Brightness brightness) {
    final primary = HSLColor.fromColor(preset.accentFor(brightness));
    final secondary = preset.isDuo
        ? HSLColor.fromColor(preset.secondaryFor(brightness))
        : HSLColor.fromAHSL(
            1.0,
            (primary.hue + 145.0) % 360.0,
            primary.saturation,
            0.70,
          );
    return CustomPaletteSpec(
      hue: primary.hue,
      saturation: primary.saturation,
      isDuo: preset.isDuo,
      secondaryHue: secondary.hue,
      secondarySaturation: secondary.saturation,
    ).normalized();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final brightness = Theme.of(context).brightness;
    final horizontalPad = AppSpacing.screenHorizontal;
    final savedCustom = CustomPaletteSpec.tryDecode(widget.initialCustomJson);
    final activePreset = AppColors.presetById(
      widget.selectedPresetId,
      customPalette: savedCustom,
    );

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          widget.header,
          ValueListenableBuilder<int>(
            valueListenable: _tab,
            builder: (context, tabIndex, _) {
              return ValueListenableBuilder<CustomPaletteSpec>(
                valueListenable: _draft,
                builder: (context, spec, _) {
                  final customPreset = AppColors.buildCustomPreset(spec);
                  final isCustomTab = tabIndex == 1;
                  final previewPreset =
                      isCustomTab ? customPreset : activePreset;
                  final isPreviewingDiff = isCustomTab &&
                      (widget.selectedPresetId != AppColors.customPresetId ||
                          savedCustom != spec);

                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPad,
                      AppSpacing.s8,
                      horizontalPad,
                      AppSpacing.s12,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppSpacing.maxContentWidth,
                        ),
                        child: Column(
                          children: [
                            _LiveStageCard(
                              preset: previewPreset,
                              brightness: brightness,
                              isPreviewing: isPreviewingDiff,
                              heroAmount: widget.previewHeroAmount,
                              deltaAmount: widget.previewDeltaAmount,
                            ),
                            const SizedBox(height: AppSpacing.s12),
                            _StudioTabSwitch(
                              selectedIndex: tabIndex,
                              onChanged: (idx) => _tab.value = idx,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
          Expanded(
            child: ValueListenableBuilder<int>(
              valueListenable: _tab,
              builder: (context, tabIndex, _) {
                if (tabIndex == 1) {
                  return ValueListenableBuilder<CustomPaletteSpec>(
                    valueListenable: _draft,
                    builder: (context, spec, _) {
                      final customPreset = AppColors.buildCustomPreset(spec);
                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        padding: EdgeInsets.fromLTRB(
                          horizontalPad,
                          AppSpacing.s4,
                          horizontalPad,
                          widget.bottomInset + AppSpacing.s24,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: AppSpacing.maxContentWidth,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _CustomPaletteTab(
                                  spec: spec,
                                  previewPreset: customPreset,
                                  brightness: brightness,
                                  isSelected: widget.selectedPresetId ==
                                      AppColors.customPresetId,
                                  isSaving: widget.isSaving,
                                  onChanged: (next) =>
                                      _draft.value = next.normalized(),
                                  onSeedFromActive: () => _draft.value =
                                      _specFromPreset(activePreset, brightness),
                                  onApply: () =>
                                      widget.onApplyCustom(spec.toJsonString()),
                                ),
                                const SizedBox(height: AppSpacing.s16),
                                Text(
                                  'settings.palette_saturation_bounds'.tr(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: palette.textTertiary),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPad,
                        AppSpacing.s4,
                        horizontalPad,
                        AppSpacing.s8,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _SectionLabel(
                          label: 'settings.palette_featured'.tr(),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                      sliver: _buildPresetGrid(
                        context,
                        AppColors.featuredPresets,
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPad,
                        AppSpacing.s20,
                        horizontalPad,
                        AppSpacing.s8,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _SectionLabel(
                          label: 'settings.palette_more'.tr(),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPad,
                        AppSpacing.s4,
                        horizontalPad,
                        widget.bottomInset + AppSpacing.s24,
                      ),
                      sliver: _buildPresetGrid(
                        context,
                        AppColors.morePresets,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  SliverGrid _buildPresetGrid(BuildContext context, List<ThemePreset> presets) {
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);
    final extraHeight = (textScale - 1.0).clamp(0.0, 1.5) * 44.0;
    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.s12,
        crossAxisSpacing: AppSpacing.s12,
        mainAxisExtent: 146.0 + extraHeight,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final preset = presets[index];
          return _PresetGridTile(
            preset: preset,
            isSelected: widget.selectedPresetId == preset.id,
            enabled: !widget.isSaving,
            deltaAmount: widget.previewDeltaAmount,
            onTap: () => widget.onSelectPreset(preset.id),
          );
        },
        childCount: presets.length,
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Semantics(
      header: true,
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .labelMedium
            ?.copyWith(color: palette.textSecondary),
      ),
    );
  }
}

int _scalePreview(int wholeUnits, int decimals) {
  var scale = 1;
  for (var i = 0; i < decimals; i++) {
    scale *= 10;
  }
  return wholeUnits * scale;
}
