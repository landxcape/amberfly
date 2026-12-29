import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class ProjectedBreakdownSheet extends StatelessWidget {
  const ProjectedBreakdownSheet({
    super.key,
    required this.projection,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
  });

  final ProjectedExpenseBreakdown projection;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;

  static Future<void> show(
    BuildContext context, {
    required ProjectedExpenseBreakdown projection,
    required String currencyCode,
    required String currencySymbol,
    required int decimalPlaces,
    required bool obscured,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ProjectedBreakdownSheet(
        projection: projection,
        currencyCode: currencyCode,
        currencySymbol: currencySymbol,
        decimalPlaces: decimalPlaces,
        obscured: obscured,
      ),
    );
  }

  String _fmt(int minor) => obscured
      ? '••••'
      : MoneyUtils.format(
          minor,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          decimalPlaces: decimalPlaces,
        );

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    return FloatingGrainSheet(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s0,
        AppSpacing.screenHorizontal,
        AppSpacing.s24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.s16),
          Text(
            'analysis.projection_sheet_title'.tr(),
              style: textTheme.labelMedium?.copyWith(color: palette.textSecondary),
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              _fmt(projection.totalProjectedMinor),
              style: AppTextTheme.tabular(
                (textTheme.headlineMedium ?? const TextStyle()).copyWith(
                  color: palette.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            _SheetRow(
              label: 'analysis.projection_spent_so_far'.tr(),
              value: _fmt(projection.spentSoFarMinor),
              valueColor: palette.textPrimary,
            ),
            if (projection.fixedDueMinor > 0) ...[
              const SizedBox(height: AppSpacing.s12),
              _SheetRow(
                label: 'analysis.projection_fixed_due'.tr(),
                subtitle: projection.fixedDueNames.isNotEmpty
                    ? projection.fixedDueNames.join(', ')
                    : null,
                value: '+${_fmt(projection.fixedDueMinor)}',
                valueColor: palette.accentText,
              ),
            ],
            if (projection.estimatedRemainingVariableMinor > 0 && projection.remainingDays > 0) ...[
              const SizedBox(height: AppSpacing.s12),
              _SheetRow(
                label: 'analysis.projection_variable_left'.tr(),
                subtitle: 'analysis.projection_variable_sub'.tr(
                  namedArgs: {
                    'days': '${projection.remainingDays}',
                    'pace': _fmt(projection.blendedDailyPaceMinor),
                  },
                ),
                value: '+${_fmt(projection.estimatedRemainingVariableMinor)}',
                valueColor: palette.textSecondary,
              ),
            ],
            if (projection.outlierExcessMinor > 0) ...[
              const SizedBox(height: AppSpacing.s12),
              _SheetRow(
                label: 'analysis.projection_outliers_once'.tr(),
                value: _fmt(projection.outlierExcessMinor),
                valueColor: palette.textTertiary,
              ),
            ],
            const SizedBox(height: AppSpacing.s16),
            Container(
              height: AppSpacing.hairlineBorder,
              color: palette.border.withValues(alpha: 0.45),
            ),
            const SizedBox(height: AppSpacing.s12),
            Text(
              'analysis.projection_baseline_note'.tr(
                namedArgs: {
                  'months': projection.baselineLabel,
                  'core': _fmt(projection.coreDailyPaceMinor),
                  'prior': _fmt(projection.priorCoreDailyMinor),
                },
              ),
              style: textTheme.bodySmall?.copyWith(color: palette.textTertiary),
            ),
          ],
        ),
    );
  }
}

class _SheetRow extends StatelessWidget {
  const _SheetRow({
    required this.label,
    this.subtitle,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String? subtitle;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.bodyMedium?.copyWith(color: palette.textPrimary),
              ),
              if (subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.s2),
                Text(
                  subtitle!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(color: palette.textTertiary),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.s12),
        Text(
          value,
          style: AppTextTheme.tabular(
            (textTheme.bodyMedium ?? const TextStyle()).copyWith(
              color: valueColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
