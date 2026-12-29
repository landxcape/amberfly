import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Budget progress card list with explicit text status badges, optional
/// today-pace markers, and an optional unbudgeted expenses summary row.
class BudgetProgressList extends StatelessWidget {
  const BudgetProgressList({
    super.key,
    required this.items,
    required this.unbudgetedExpenseMinor,
    required this.unbudgetedExpenseCount,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    this.obscured = false,
    this.onBudgetTap,
    this.onUnbudgetedTap,
  });

  final List<BudgetProgressItem> items;
  final int unbudgetedExpenseMinor;
  final int unbudgetedExpenseCount;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final ValueChanged<String>? onBudgetTap;
  final VoidCallback? onUnbudgetedTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final showUnbudgeted = unbudgetedExpenseCount > 0;

    if (items.isEmpty && !showUnbudgeted) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
        child: EmptyStateView(
          icon: Icons.pie_chart_outline_rounded,
          title: 'analysis.budgets_empty'.tr(),
          message: 'analysis.empty_message'.tr(),
        ),
      );
    }

    final hairline = palette.border.withValues(alpha: 0.45);

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0)
            Divider(
              height: AppSpacing.hairlineBorder,
              thickness: AppSpacing.hairlineBorder,
              color: hairline,
              indent: AppSpacing.s16,
              endIndent: AppSpacing.s16,
            ),
          _BudgetProgressRow(
            item: items[i],
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
            palette: palette,
            textTheme: textTheme,
            obscured: obscured,
            onTap: onBudgetTap == null ? null : () => onBudgetTap!(items[i].budgetId),
          ),
        ],
        if (showUnbudgeted) ...[
          if (items.isNotEmpty)
            Divider(
              height: AppSpacing.hairlineBorder,
              thickness: AppSpacing.hairlineBorder,
              color: hairline,
              indent: AppSpacing.s16,
              endIndent: AppSpacing.s16,
            ),
          _UnbudgetedRow(
            amountMinor: unbudgetedExpenseMinor,
            count: unbudgetedExpenseCount,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
            palette: palette,
            textTheme: textTheme,
            obscured: obscured,
            onTap: onUnbudgetedTap,
          ),
        ],
      ],
    );
  }
}

class _BudgetProgressRow extends StatelessWidget {
  const _BudgetProgressRow({
    required this.item,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.palette,
    required this.textTheme,
    required this.obscured,
    this.onTap,
  });

  final BudgetProgressItem item;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;
  final bool obscured;
  final VoidCallback? onTap;

  String _format(int minor) {
    if (obscured) return '••••';
    return MoneyUtils.format(
      minor,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      decimalPlaces: decimalPlaces,
    );
  }

  @override
  Widget build(BuildContext context) {
    final limit = item.limitMinor;
    final hasLimit = limit != null && limit > 0;
    final ratio = hasLimit ? (item.spentMinor / limit) : null;
    final fillRatio = ratio == null ? 0.0 : ratio.clamp(0.0, 1.0);
    final usedPercent = ratio == null ? null : (ratio * 100).round();

    final Color barColor;
    final Color barBg;
    final Color badgeFg;
    final Color badgeBg;
    final IconData badgeIcon;
    final String badgeLabel;

    if (item.isOver) {
      barColor = palette.expense;
      barBg = palette.expenseBg;
      badgeFg = palette.expenseText;
      badgeBg = palette.expenseBg;
      badgeIcon = Icons.warning_amber_rounded;
      badgeLabel = usedPercent != null
          ? 'analysis.budget_used_percent'.tr(namedArgs: {'percent': '$usedPercent'})
          : 'analysis.budget_no_limit'.tr();
    } else if (item.isAtRisk) {
      barColor = palette.accent;
      barBg = palette.pendingBg;
      badgeFg = palette.pendingText;
      badgeBg = palette.pendingBg;
      badgeIcon = Icons.schedule_rounded;
      badgeLabel = 'analysis.budget_at_risk'.tr();
    } else if (hasLimit) {
      barColor = palette.income;
      barBg = palette.incomeBg;
      final isActivePace = item.elapsedRatio != null;
      if (isActivePace) {
        badgeFg = palette.incomeText;
        badgeBg = palette.incomeBg;
        badgeIcon = Icons.check_circle_outline_rounded;
        badgeLabel = 'analysis.budget_on_pace'.tr();
      } else {
        badgeFg = palette.textSecondary;
        badgeBg = palette.raisedSurface;
        badgeIcon = Icons.pie_chart_outline_rounded;
        badgeLabel = 'analysis.budget_used_percent'.tr(namedArgs: {'percent': '$usedPercent'});
      }
    } else {
      barColor = palette.textTertiary;
      barBg = palette.raisedSurface;
      badgeFg = palette.textSecondary;
      badgeBg = palette.raisedSurface;
      badgeIcon = Icons.remove_circle_outline_rounded;
      badgeLabel = 'analysis.budget_no_limit'.tr();
    }

    final spentText = _format(item.spentMinor);
    final summaryText = hasLimit
        ? 'analysis.budget_of_limit'.tr(
            namedArgs: {
              'spent': spentText,
              'limit': _format(limit),
            },
          )
        : spentText;

    String? subline;
    Color sublineColor = palette.textSecondary;
    if (item.isOver && limit != null) {
      subline = 'analysis.budget_over'.tr(
        namedArgs: {'amount': _format(item.spentMinor - limit)},
      );
      sublineColor = palette.expenseText;
    } else if (item.isAtRisk && item.projectedMinor != null && limit != null) {
      subline = 'analysis.budget_projected_over'.tr(
        namedArgs: {
          'projected': _format(item.projectedMinor!),
          'limit': _format(limit),
        },
      );
      sublineColor = palette.pendingText;
    } else if (item.remainingPerDayMinor != null) {
      subline = 'analysis.budget_left_per_day'.tr(
        namedArgs: {'amount': _format(item.remainingPerDayMinor!)},
      );
    } else if (hasLimit) {
      final left = (limit - item.spentMinor).clamp(0, limit);
      subline = 'analysis.budget_left'.tr(
        namedArgs: {'amount': _format(left)},
      );
    }

    final semanticsParts = <String>[
      item.name,
      badgeLabel,
      summaryText,
      ?subline,
    ];

    return Semantics(
      button: onTap != null,
      label: semanticsParts.join(', '),
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s8),
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s8,
                          vertical: AppSpacing.s2,
                        ),
                        decoration: ShapeDecoration(
                          color: badgeBg,
                          shape: const StadiumBorder(),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(badgeIcon, size: AppSpacing.iconXs, color: badgeFg),
                            const SizedBox(width: AppSpacing.s4),
                            Flexible(
                              child: Text(
                                badgeLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextTheme.tabular(
                                  (textTheme.labelSmall ?? const TextStyle()).copyWith(
                                    color: badgeFg,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (onTap != null) ...[
                      const SizedBox(width: AppSpacing.s4),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: AppSpacing.iconSm,
                        color: palette.textTertiary,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSpacing.s6),
                Text(
                  summaryText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextTheme.tabular(
                    (textTheme.bodyMedium ?? const TextStyle()).copyWith(
                      color: palette.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (hasLimit) ...[
                  const SizedBox(height: AppSpacing.s8),
                  _BudgetProgressBar(
                    fillRatio: fillRatio,
                    elapsedRatio: item.elapsedRatio,
                    barColor: barColor,
                    barBg: barBg,
                    markerColor: palette.textPrimary.withValues(alpha: 0.72),
                  ),
                ],
                if (subline != null) ...[
                  const SizedBox(height: AppSpacing.s6),
                  Text(
                    subline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextTheme.tabular(
                      (textTheme.labelSmall ?? const TextStyle()).copyWith(
                        color: sublineColor,
                        fontWeight: (item.isOver || item.isAtRisk) ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BudgetProgressBar extends StatelessWidget {
  const _BudgetProgressBar({
    required this.fillRatio,
    required this.elapsedRatio,
    required this.barColor,
    required this.barBg,
    required this.markerColor,
  });

  final double fillRatio;
  final double? elapsedRatio;
  final Color barColor;
  final Color barBg;
  final Color markerColor;

  static const double _barHeight = 8.0;
  static const double _tickWidth = 2.0;
  static const double _tickOverhang = 2.0;

  @override
  Widget build(BuildContext context) {
    final pace = elapsedRatio?.clamp(0.0, 1.0);

    return SizedBox(
      height: _barHeight + (_tickOverhang * 2),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final tickLeft = pace == null
              ? null
              : ((width * pace) - (_tickWidth / 2)).clamp(0.0, (width - _tickWidth).clamp(0.0, width));

          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.centerLeft,
            children: [
              ClipRSuperellipse(
                borderRadius: AppRadius.brStadium,
                child: SizedBox(
                  height: _barHeight,
                  width: width,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(color: barBg),
                      if (fillRatio > 0)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: fillRatio,
                            heightFactor: 1.0,
                            child: DecoratedBox(
                              decoration: ShapeDecoration(
                                color: barColor,
                                shape: const StadiumBorder(),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (tickLeft != null)
                Positioned(
                  left: tickLeft,
                  top: 0,
                  bottom: 0,
                  child: Semantics(
                    label: 'analysis.budget_pace_marker'.tr(),
                    child: Container(
                      key: const Key('budget_pace_marker'),
                      width: _tickWidth,
                      decoration: ShapeDecoration(
                        color: markerColor,
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _UnbudgetedRow extends StatelessWidget {
  const _UnbudgetedRow({
    required this.amountMinor,
    required this.count,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.palette,
    required this.textTheme,
    required this.obscured,
    this.onTap,
  });

  final int amountMinor;
  final int count;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;
  final bool obscured;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final title = 'analysis.budget_unbudgeted'.tr();
    final amountText = obscured
        ? '••••'
        : MoneyUtils.format(
            amountMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          );
    final countText = 'analysis.budget_unbudgeted_count'.tr(
      namedArgs: {
        'count': '$count',
        'amount': amountText,
      },
    );

    return Semantics(
      button: onTap != null,
      label: '$title, $countText',
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            child: Row(
              children: [
                Container(
                  width: AppSpacing.s32,
                  height: AppSpacing.s32,
                  decoration: ShapeDecoration(
                    color: palette.raisedSurface,
                    shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
                  ),
                  child: Icon(
                    Icons.label_off_outlined,
                    size: AppSpacing.iconSm,
                    color: palette.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        countText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextTheme.tabular(
                          (textTheme.labelSmall ?? const TextStyle()).copyWith(
                            color: palette.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (onTap != null) ...[
                  const SizedBox(width: AppSpacing.s8),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: AppSpacing.iconSm,
                    color: palette.textTertiary,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
