import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Selected display options returned from [DisplayOptionsSheet].
@immutable
class DisplayOptionsResult {
  const DisplayOptionsResult({
    required this.mode,
    required this.showTotal,
    required this.carryOver,
  });

  final PeriodMode mode;
  final bool showTotal;
  final bool carryOver;
}

/// Frosted modal sheet controlling `PeriodMode`, `Show total`, and `Carry over`.
class DisplayOptionsSheet extends StatefulWidget {
  const DisplayOptionsSheet({
    super.key,
    required this.initialMode,
    required this.initialShowTotal,
    required this.initialCarryOver,
  });

  final PeriodMode initialMode;
  final bool initialShowTotal;
  final bool initialCarryOver;

  static Future<DisplayOptionsResult?> show(
    BuildContext context, {
    required PeriodMode mode,
    required bool showTotal,
    required bool carryOver,
  }) {
    return showModalBottomSheet<DisplayOptionsResult>(
      context: context,
      useRootNavigator: true,
      backgroundColor: AppColors.transparent,
      isScrollControlled: true,
      builder: (_) => DisplayOptionsSheet(
        initialMode: mode,
        initialShowTotal: showTotal,
        initialCarryOver: carryOver,
      ),
    );
  }

  @override
  State<DisplayOptionsSheet> createState() => _DisplayOptionsSheetState();
}

class _DisplayOptionsSheetState extends State<DisplayOptionsSheet> {
  static const List<PeriodMode> _modes = <PeriodMode>[
    PeriodMode.daily,
    PeriodMode.weekly,
    PeriodMode.monthly,
    PeriodMode.threeMonths,
    PeriodMode.sixMonths,
    PeriodMode.yearly,
    PeriodMode.ytd,
  ];

  late final ValueNotifier<PeriodMode> _mode;
  late final ValueNotifier<bool> _showTotal;
  late final ValueNotifier<bool> _carryOver;

  @override
  void initState() {
    super.initState();
    _mode = ValueNotifier<PeriodMode>(widget.initialMode);
    _showTotal = ValueNotifier<bool>(widget.initialShowTotal);
    _carryOver = ValueNotifier<bool>(widget.initialCarryOver);
  }

  @override
  void dispose() {
    _mode.dispose();
    _showTotal.dispose();
    _carryOver.dispose();
    super.dispose();
  }

  String _modeLabel(PeriodMode mode) {
    return switch (mode) {
      PeriodMode.daily => 'period.daily'.tr(),
      PeriodMode.weekly => 'period.weekly'.tr(),
      PeriodMode.monthly => 'period.monthly'.tr(),
      PeriodMode.threeMonths => 'period.three_months'.tr(),
      PeriodMode.sixMonths => 'period.six_months'.tr(),
      PeriodMode.yearly => 'period.yearly'.tr(),
      PeriodMode.ytd => 'period.ytd'.tr(),
      PeriodMode.allTime => 'period.all_time'.tr(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    return FloatingGrainSheet(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s0,
        AppSpacing.s20,
        AppSpacing.s20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.s16),
          Text(
            'transactions.display_options'.tr(),
            style: textTheme.titleLarge?.copyWith(color: palette.textPrimary),
          ),
          const SizedBox(height: AppSpacing.s16),
          Text(
            'transactions.view_mode'.tr(),
            style: textTheme.labelLarge?.copyWith(color: palette.textSecondary),
          ),
          const SizedBox(height: AppSpacing.s8),
          ValueListenableBuilder<PeriodMode>(
            valueListenable: _mode,
            builder: (context, currentMode, _) => Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: _modes.map((mode) {
                final selected = currentMode == mode;
                return Semantics(
                  button: true,
                  selected: selected,
                  label: _modeLabel(mode),
                  child: ChoiceChip(
                    label: Text(_modeLabel(mode)),
                    selected: selected,
                    onSelected: (_) => _mode.value = mode,
                    shape: const StadiumBorder(),
                    checkmarkColor: palette.accentText,
                    side: selected
                        ? BorderSide.none
                        : BorderSide(
                            color: palette.border.withValues(alpha: 0.45),
                            width: AppSpacing.hairlineBorder,
                          ),
                    selectedColor: palette.accentContainer,
                    backgroundColor: palette.surface.withValues(alpha: 0.6),
                    labelStyle: textTheme.labelMedium?.copyWith(
                      color: selected ? palette.accentText : palette.textPrimary,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.s20),
          Divider(
            color: palette.border.withValues(alpha: 0.45),
            height: AppSpacing.hairlineBorder,
          ),
          const SizedBox(height: AppSpacing.s12),
          ValueListenableBuilder<bool>(
            valueListenable: _showTotal,
            builder: (context, showTotal, _) => _OptionToggleRow(
              label: 'transactions.period_show_total'.tr(),
              valueLabel: showTotal ? 'period.yes'.tr() : 'period.no'.tr(),
              value: showTotal,
              onChanged: (v) => _showTotal.value = v,
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
          ValueListenableBuilder<bool>(
            valueListenable: _carryOver,
            builder: (context, carryOver, _) => _OptionToggleRow(
              label: 'transactions.period_carry_over'.tr(),
              subtitle: 'period.carry_over_note'.tr(),
              valueLabel: carryOver ? 'period.on'.tr() : 'period.off'.tr(),
              value: carryOver,
              onChanged: (v) => _carryOver.value = v,
            ),
          ),
          const SizedBox(height: AppSpacing.s20),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: AppSpacing.minTouchTarget,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('common.cancel'.tr()),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: SizedBox(
                  height: AppSpacing.minTouchTarget,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(
                      DisplayOptionsResult(
                        mode: _mode.value,
                        showTotal: _showTotal.value,
                        carryOver: _carryOver.value,
                      ),
                    ),
                    child: Text('common.done'.tr()),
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

class _OptionToggleRow extends StatelessWidget {
  const _OptionToggleRow({
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String label;
  final String valueLabel;
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.titleMedium?.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: AppSpacing.s2),
                  Text(
                    subtitle!,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s8),
          Text(
            valueLabel,
            style: textTheme.labelMedium?.copyWith(
              color: value ? palette.accentText : palette.textTertiary,
            ),
          ),
          const SizedBox(width: AppSpacing.s4),
          Switch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
