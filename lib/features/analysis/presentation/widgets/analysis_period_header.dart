import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:amberfly/shared/widgets/month_picker_sheet.dart';
import 'package:amberfly/shared/widgets/period_nav_row.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AnalysisPeriodHeader extends StatelessWidget {
  const AnalysisPeriodHeader({
    super.key,
    required this.range,
    required this.modes,
    this.syncStatusPill,
    required this.onShiftPeriod,
    required this.onSelectPeriod,
    required this.onModeChanged,
  });

  final PeriodRange range;
  final List<PeriodMode> modes;
  final Widget? syncStatusPill;
  final ValueChanged<int> onShiftPeriod;
  final ValueChanged<DateTime> onSelectPeriod;
  final ValueChanged<PeriodMode> onModeChanged;

  Future<void> _openPicker(BuildContext context) async {
    final now = DateTime.now();
    final safeInitial = range.anchor.isAfter(now) ? now : range.anchor;
    final DateTime? picked = range.mode == PeriodMode.daily
        ? await showDatePicker(
            context: context,
            initialDate: safeInitial,
            firstDate: DateTime(2000),
            lastDate: now,
          )
        : await MonthPickerSheet.show(
            context,
            initialDate: safeInitial,
            yearOnly: range.mode == PeriodMode.yearly,
          );
    if (picked != null) {
      HapticFeedback.selectionClick();
      onSelectPeriod(picked);
    }
  }

  Future<void> _openModePicker(BuildContext context) async {
    HapticFeedback.selectionClick();
    final picked = await showFloatingGrainSheet<PeriodMode>(
      context: context,
      builder: (_) => _PeriodModeSheet(
        modes: modes,
        selectedMode: range.mode,
      ),
    );
    if (picked != null && picked != range.mode) {
      onModeChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final currentLabel = _shortModeLabel(range.mode);
    final currentSemanticLabel = _modeLabel(range.mode);

    return PeriodNavRow(
      period: range,
      onPrevious: () => onShiftPeriod(-1),
      onNext: () => onShiftPeriod(1),
      onPeriodTap: () => _openPicker(context),
      onJumpToCurrent: () => onSelectPeriod(DateTime.now()),
      trailing: Padding(
        padding: const EdgeInsets.only(right: AppSpacing.s8),
        child: Semantics(
          button: true,
          label: currentSemanticLabel,
          child: InkWell(
            onTap: () => _openModePicker(context),
            borderRadius: AppRadius.brStadium,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.minTouchTarget,
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s8,
                    vertical: AppSpacing.s6,
                  ),
                  decoration: ShapeDecoration(
                    color: palette.accentContainer,
                    shape: const StadiumBorder(),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currentLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelMedium?.copyWith(
                          color: palette.accentText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s2),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 16,
                        color: palette.accentText,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static String _shortModeLabel(PeriodMode mode) {
    return switch (mode) {
      PeriodMode.daily => '1D',
      PeriodMode.weekly => '1W',
      PeriodMode.monthly => '1M',
      PeriodMode.threeMonths => '3M',
      PeriodMode.sixMonths => '6M',
      PeriodMode.yearly => '1Y',
      PeriodMode.ytd => 'YTD',
      PeriodMode.allTime => 'All',
    };
  }

  static String _modeLabel(PeriodMode mode) {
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
}

class _PeriodModeSheet extends StatelessWidget {
  const _PeriodModeSheet({
    required this.modes,
    required this.selectedMode,
  });

  final List<PeriodMode> modes;
  final PeriodMode selectedMode;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dividerColor = palette.border.withValues(alpha: 0.45);

    return FloatingGrainSheet(
      maxHeightFactor: 0.72,
      padding: const EdgeInsets.only(bottom: AppSpacing.s12),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppSpacing.s8),
            for (var i = 0; i < modes.length; i++) ...[
              if (i > 0)
                Divider(
                  color: dividerColor,
                  height: AppSpacing.hairlineBorder,
                  thickness: AppSpacing.hairlineBorder,
                  indent: AppSpacing.screenHorizontal,
                  endIndent: AppSpacing.screenHorizontal,
                ),
              _PeriodModeRow(
                label: AnalysisPeriodHeader._modeLabel(modes[i]),
                selected: modes[i] == selectedMode,
                palette: palette,
                textTheme: textTheme,
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.of(context).pop(modes[i]);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PeriodModeRow extends StatelessWidget {
  const _PeriodModeRow({
    required this.label,
    required this.selected,
    required this.palette,
    required this.textTheme,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal,
            vertical: AppSpacing.s12,
          ),
          color: selected ? palette.accentContainer.withValues(alpha: 0.5) : AppColors.transparent,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(
                    color: selected ? palette.accentText : palette.textPrimary,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_rounded,
                  size: AppSpacing.iconSm,
                  color: palette.accentText,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
