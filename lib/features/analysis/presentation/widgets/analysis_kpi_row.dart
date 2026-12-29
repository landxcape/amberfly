import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AnalysisKpiRow extends StatelessWidget {
  const AnalysisKpiRow({
    super.key,
    required this.snapshot,
    required this.obscured,
  });

  final AnalysisSnapshot snapshot;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final rate = snapshot.savingsRatePercent;
    final rateText = rate == null ? '—' : '${rate.toStringAsFixed(1)}%';
    final rateColor = rate == null
        ? palette.textSecondary
        : (rate >= 0 ? palette.incomeText : palette.expenseText);
    final avgSpendText = obscured
        ? '••••'
        : MoneyUtils.format(
            snapshot.avgDailySpendMinor,
            currencyCode: snapshot.currencyCode,
            currencySymbol: snapshot.currencySymbol,
            decimalPlaces: snapshot.decimalPlaces,
          );
    final coreSubtitle = snapshot.coreDailySpendMinor == null
        ? null
        : 'analysis.core_daily_short'.tr(
            namedArgs: {
              'amount': obscured
                  ? '••••'
                  : MoneyUtils.format(
                      snapshot.coreDailySpendMinor!,
                      currencyCode: snapshot.currencyCode,
                      currencySymbol: snapshot.currencySymbol,
                      decimalPlaces: snapshot.decimalPlaces,
                    ),
            },
          );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _KpiTile(
            label: 'analysis.savings_rate'.tr(),
            value: rateText,
            valueColor: rateColor,
          ),
        ),
        const SizedBox(width: AppSpacing.s12),
        Expanded(
          child: _KpiTile(
            label: 'analysis.avg_daily_spend'.tr(),
            value: avgSpendText,
            valueColor: palette.textPrimary,
            subtitle: coreSubtitle,
          ),
        ),
      ],
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.valueColor,
    this.subtitle,
  });

  final String label;
  final String value;
  final Color valueColor;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br16,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall,
          ),
          const SizedBox(height: AppSpacing.s4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextTheme.tabular(
              (textTheme.titleMedium ?? const TextStyle()).copyWith(
                color: valueColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppSpacing.s2),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextTheme.tabular(
                (textTheme.labelSmall ?? const TextStyle()).copyWith(
                  color: palette.textTertiary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
