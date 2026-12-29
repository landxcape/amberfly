import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_delta_badge.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Ranked horizontal proportional progress bars for category breakdown.
/// Every row is tappable to drill down into matching ledger search results.
class CategoryBreakdownList extends StatelessWidget {
  const CategoryBreakdownList({
    super.key,
    required this.items,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.isExpense,
    this.obscured = false,
    this.onCategoryTap,
  });

  final List<CategoryBreakdownItem> items;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool isExpense;
  final bool obscured;
  final ValueChanged<CategoryBreakdownItem>? onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
        child: EmptyStateView(
          icon: Icons.bar_chart_rounded,
          title: 'analysis.empty_title'.tr(),
          message: 'analysis.empty_message'.tr(),
        ),
      );
    }

    final barColor = isExpense ? palette.expense : palette.income;
    final barBg = isExpense ? palette.expenseBg : palette.incomeBg;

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
          _CategoryBarRow(
            item: items[i],
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
            isExpense: isExpense,
            barColor: barColor,
            barBg: barBg,
            palette: palette,
            textTheme: textTheme,
            obscured: obscured,
            onTap: onCategoryTap == null ? null : () => onCategoryTap!(items[i]),
          ),
        ],
      ],
    );
  }
}

class _CategoryBarRow extends StatelessWidget {
  const _CategoryBarRow({
    required this.item,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.isExpense,
    required this.barColor,
    required this.barBg,
    required this.palette,
    required this.textTheme,
    required this.obscured,
    this.onTap,
  });

  final CategoryBreakdownItem item;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool isExpense;
  final Color barColor;
  final Color barBg;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;
  final bool obscured;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final displayName = item.id == AnalysisLocalDataSourceImpl.uncategorizedId
        ? 'common.uncategorized'.tr()
        : item.name;
    final resolved = CategoryIconMap.resolve(displayName, palette);
    final percentText = '${(item.shareBasisPoints / 100).toStringAsFixed(1)}%';
    final amountText = obscured
        ? '••••'
        : MoneyUtils.format(
            item.amountMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          );
    final ratio = item.share.clamp(0.0, 1.0);
    final hasDelta = AnalysisDeltaBadge.hasBaseline(item.amountMinor, item.prevAmountMinor);

    return Semantics(
      button: onTap != null,
      label: '$displayName, $amountText, $percentText, ${item.transactionCount}',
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
                    Container(
                      width: AppSpacing.s32,
                      height: AppSpacing.s32,
                      decoration: ShapeDecoration(
                        color: palette.raisedSurface,
                        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
                      ),
                      child: Icon(resolved.icon, size: AppSpacing.iconSm, color: resolved.color),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: AppSpacing.s2),
                          Wrap(
                            spacing: AppSpacing.s6,
                            runSpacing: AppSpacing.s2,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                '${item.transactionCount} · $percentText',
                                style: AppTextTheme.tabular(
                                  (textTheme.labelSmall ?? const TextStyle()).copyWith(
                                    color: palette.textSecondary,
                                  ),
                                ),
                              ),
                              if (hasDelta)
                                AnalysisDeltaBadge(
                                  currentMinor: item.amountMinor,
                                  previousMinor: item.prevAmountMinor,
                                  invertSentiment: isExpense,
                                  obscured: obscured,
                                  compact: true,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s8),
                    Text(
                      amountText,
                      style: AppTextTheme.tabular(
                        (textTheme.bodyLarge ?? const TextStyle()).copyWith(
                          fontWeight: FontWeight.w600,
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
                const SizedBox(height: AppSpacing.s8),
                ClipRSuperellipse(
                  borderRadius: AppRadius.brStadium,
                  child: SizedBox(
                    height: AppSpacing.s6,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ColoredBox(color: barBg),
                        if (ratio > 0)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: ratio,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
