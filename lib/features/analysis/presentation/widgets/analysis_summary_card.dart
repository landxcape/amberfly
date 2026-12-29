import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_delta_badge.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AnalysisSummaryCard extends StatelessWidget {
  const AnalysisSummaryCard({
    super.key,
    required this.snapshot,
    required this.obscured,
  });

  final AnalysisSnapshot snapshot;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final heroColor = Color.lerp(
      palette.surface,
      palette.accentContainer,
      isDark ? 0.55 : 0.72,
    )!;

    final netColor = snapshot.periodNetMinor >= 0 ? palette.incomeText : palette.expenseText;
    final netFormatted = obscured
        ? '••••'
        : MoneyUtils.format(
            snapshot.periodNetMinor,
            currencyCode: snapshot.currencyCode,
            currencySymbol: snapshot.currencySymbol,
            decimalPlaces: snapshot.decimalPlaces,
            showSign: true,
          ).replaceFirst(RegExp(r'^-'), '−');

    final totalFlow = snapshot.periodIncomeMinor + snapshot.periodExpenseMinor;
    final incomeFlex = totalFlow > 0 ? ((snapshot.periodIncomeMinor * 1000) ~/ totalFlow) : 0;
    final expenseFlex = totalFlow > 0 ? (1000 - incomeFlex) : 0;

    return GrainSurface(
      color: heroColor,
      borderRadius: AppRadius.br16,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'transactions.total_upper'.tr(),
                      style: textTheme.labelSmall?.copyWith(color: palette.textSecondary),
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      netFormatted,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextTheme.tabular(
                        (textTheme.headlineMedium ?? const TextStyle()).copyWith(
                          color: netColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AnalysisDeltaBadge(
                currentMinor: snapshot.periodNetMinor,
                previousMinor: snapshot.prevNetMinor,
                invertSentiment: false,
                obscured: obscured,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s12),
          ClipRSuperellipse(
            borderRadius: AppRadius.brStadium,
            child: SizedBox(
              height: AppSpacing.s6,
              child: totalFlow <= 0
                  ? ColoredBox(color: palette.raisedSurface)
                  : Row(
                      children: [
                        if (incomeFlex > 0)
                          Expanded(
                            flex: incomeFlex,
                            child: ColoredBox(color: palette.income),
                          ),
                        if (expenseFlex > 0)
                          Expanded(
                            flex: expenseFlex,
                            child: ColoredBox(color: palette.expense),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          Row(
            children: [
              Expanded(
                child: _SummaryColumn(
                  label: 'transactions.expense_upper'.tr(),
                  amountMinor: snapshot.periodExpenseMinor,
                  prevAmountMinor: snapshot.prevExpenseMinor,
                  currencyCode: snapshot.currencyCode,
                  currencySymbol: snapshot.currencySymbol,
                  decimalPlaces: snapshot.decimalPlaces,
                  prefix: '−',
                  color: palette.expenseText,
                  invertSentiment: true,
                  obscured: obscured,
                  alignEnd: false,
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: _SummaryColumn(
                  label: 'transactions.income_upper'.tr(),
                  amountMinor: snapshot.periodIncomeMinor,
                  prevAmountMinor: snapshot.prevIncomeMinor,
                  currencyCode: snapshot.currencyCode,
                  currencySymbol: snapshot.currencySymbol,
                  decimalPlaces: snapshot.decimalPlaces,
                  prefix: '+',
                  color: palette.incomeText,
                  invertSentiment: false,
                  obscured: obscured,
                  alignEnd: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryColumn extends StatelessWidget {
  const _SummaryColumn({
    required this.label,
    required this.amountMinor,
    required this.prevAmountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.color,
    required this.prefix,
    required this.invertSentiment,
    required this.obscured,
    required this.alignEnd,
  });

  final String label;
  final int amountMinor;
  final int prevAmountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final Color color;
  final String prefix;
  final bool invertSentiment;
  final bool obscured;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final formatted = obscured
        ? '••••'
        : '$prefix${MoneyUtils.format(
            amountMinor.abs(),
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          )}';

    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.labelSmall,
        ),
        const SizedBox(height: AppSpacing.s2),
        Text(
          formatted,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextTheme.tabular(
            (textTheme.bodyLarge ?? const TextStyle()).copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (AnalysisDeltaBadge.hasBaseline(amountMinor, prevAmountMinor)) ...[
          const SizedBox(height: AppSpacing.s4),
          AnalysisDeltaBadge(
            currentMinor: amountMinor,
            previousMinor: prevAmountMinor,
            invertSentiment: invertSentiment,
            obscured: obscured,
            compact: true,
          ),
        ],
      ],
    );
  }
}
