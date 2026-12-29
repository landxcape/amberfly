import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/widgets/projected_breakdown_sheet.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AnalysisInsightsStrip extends StatelessWidget {
  const AnalysisInsightsStrip({
    super.key,
    required this.snapshot,
    required this.obscured,
    required this.onBudgetTap,
    required this.onUnbudgetedTap,
  });

  final AnalysisSnapshot snapshot;
  final bool obscured;
  final ValueChanged<String> onBudgetTap;
  final VoidCallback onUnbudgetedTap;

  String _format(int minor) {
    if (obscured) return '••••';
    return MoneyUtils.format(
      minor,
      currencyCode: snapshot.currencyCode,
      currencySymbol: snapshot.currencySymbol,
      decimalPlaces: snapshot.decimalPlaces,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tiles = <Widget>[];

    if (snapshot.hasAnyBudgets) {
      final alertBudget =
          snapshot.budgetProgress.where((b) => b.isOver || b.isAtRisk).firstOrNull;
      if (alertBudget != null) {
        final limit = alertBudget.limitMinor;
        final String? alertSubtitle;
        if (alertBudget.isOver && limit != null) {
          alertSubtitle = 'analysis.budget_over'.tr(
            namedArgs: {'amount': _format(alertBudget.spentMinor - limit)},
          );
        } else if (alertBudget.isAtRisk && alertBudget.projectedMinor != null && limit != null) {
          alertSubtitle = 'analysis.budget_projected_over'.tr(
            namedArgs: {
              'projected': _format(alertBudget.projectedMinor!),
              'limit': _format(limit),
            },
          );
        } else {
          alertSubtitle = null;
        }
        tiles.add(
          _InsightCard(
            label: alertBudget.isOver
                ? 'analysis.dimension_budget'.tr()
                : 'analysis.budget_at_risk'.tr(),
            title: alertBudget.name,
            subtitle: alertSubtitle,
            onTap: () => onBudgetTap(alertBudget.budgetId),
          ),
        );
      }

      if (snapshot.unbudgetedExpenseCount > 0 && tiles.length < 3) {
        tiles.add(
          _InsightCard(
            label: 'analysis.budget_unbudgeted'.tr(),
            title: 'analysis.budget_unbudgeted_count'.tr(
              namedArgs: {
                'count': '${snapshot.unbudgetedExpenseCount}',
                'amount': _format(snapshot.unbudgetedExpenseMinor),
              },
            ),
            subtitle: null,
            onTap: onUnbudgetedTap,
          ),
        );
      }
    }

    if (tiles.length < 3 && snapshot.projectedMonthEndExpenseMinor != null) {
      final projection = snapshot.projection;
      tiles.add(
        _InsightCard(
          label: 'analysis.projected_month_end'.tr(),
          title: _format(snapshot.projectedMonthEndExpenseMinor!),
          subtitle: projection != null ? 'analysis.projection_tap_hint'.tr() : null,
          showInfoIcon: projection != null,
          onTap: projection == null
              ? null
              : () => ProjectedBreakdownSheet.show(
                    context,
                    projection: projection,
                    currencyCode: snapshot.currencyCode,
                    currencySymbol: snapshot.currencySymbol,
                    decimalPlaces: snapshot.decimalPlaces,
                    obscured: obscured,
                  ),
        ),
      );
    }

    if (tiles.length < 3 && snapshot.expenseCategories.isNotEmpty) {
      final top = snapshot.expenseCategories.first;
      final topName = top.id == AnalysisLocalDataSourceImpl.uncategorizedId
          ? 'common.uncategorized'.tr()
          : top.name;
      tiles.add(
        _InsightCard(
          label: 'analysis.top_category'.tr(),
          title: topName,
          subtitle: _format(top.amountMinor),
        ),
      );
    }

    if (tiles.length < 3 && snapshot.biggestExpenseMinor != null) {
      final desc = (snapshot.biggestExpenseDescription ?? '').trim().isNotEmpty
          ? snapshot.biggestExpenseDescription!.trim()
          : 'common.uncategorized'.tr();
      tiles.add(
        _InsightCard(
          label: 'analysis.biggest_expense'.tr(),
          title: desc,
          subtitle: _format(snapshot.biggestExpenseMinor!),
        ),
      );
    }

    if (tiles.isEmpty) {
      return const SizedBox.shrink();
    }

    if (tiles.length == 1) {
      return tiles.first;
    }

    if (tiles.length == 2) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: tiles[0]),
          const SizedBox(width: AppSpacing.s8),
          Expanded(child: tiles[1]),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: tiles[0]),
            const SizedBox(width: AppSpacing.s8),
            Expanded(child: tiles[1]),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        tiles[2],
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.label,
    required this.title,
    required this.subtitle,
    this.showInfoIcon = false,
    this.onTap,
  });

  final String label;
  final String title;
  final String? subtitle;
  final bool showInfoIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: onTap != null,
      child: GrainSurface(
        color: palette.surface,
        borderRadius: AppRadius.br12,
        borderSide: BorderSide(
          color: palette.border.withValues(alpha: 0.45),
          width: AppSpacing.hairlineBorder,
        ),
        child: Material(
          type: MaterialType.transparency,
          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            customBorder: const RoundedSuperellipseBorder(
              borderRadius: AppRadius.br12,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s12,
                vertical: AppSpacing.s12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(color: palette.textSecondary),
                        ),
                      ),
                      if (showInfoIcon) ...[
                        const SizedBox(width: AppSpacing.s4),
                        Icon(
                          Icons.info_outline_rounded,
                          size: 13,
                          color: palette.textTertiary,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextTheme.tabular(
                      (textTheme.bodyMedium ?? const TextStyle()).copyWith(
                        color: palette.textPrimary,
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
            ),
          ),
        ),
      ),
    );
  }
}
