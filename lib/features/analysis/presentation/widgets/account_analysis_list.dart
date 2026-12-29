import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Per-account paired Expense/Income proportional bars for the active period.
class AccountAnalysisList extends StatelessWidget {
  const AccountAnalysisList({
    super.key,
    required this.items,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    this.obscured = false,
  });

  final List<AccountFlowItem> items;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
        child: EmptyStateView(
          icon: Icons.account_balance_rounded,
          title: 'analysis.empty_title'.tr(),
          message: 'analysis.empty_message'.tr(),
        ),
      );
    }

    final maxFlow = items.fold<int>(0, (acc, item) {
      final larger = item.expenseMinor > item.incomeMinor ? item.expenseMinor : item.incomeMinor;
      return larger > acc ? larger : acc;
    });

    final hairline = palette.border.withValues(alpha: 0.45);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) ...[
              const SizedBox(height: AppSpacing.s12),
              Divider(
                height: AppSpacing.hairlineBorder,
                thickness: AppSpacing.hairlineBorder,
                color: hairline,
                indent: AppSpacing.s16,
                endIndent: AppSpacing.s16,
              ),
              const SizedBox(height: AppSpacing.s12),
            ],
            _AccountFlowRow(
              item: items[i],
              maxFlow: maxFlow,
              currencyCode: currencyCode,
              currencySymbol: currencySymbol,
              decimalPlaces: decimalPlaces,
              palette: palette,
              textTheme: textTheme,
              obscured: obscured,
            ),
          ],
        ],
      ),
    );
  }
}

class _AccountFlowRow extends StatelessWidget {
  const _AccountFlowRow({
    required this.item,
    required this.maxFlow,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.palette,
    required this.textTheme,
    required this.obscured,
  });

  final AccountFlowItem item;
  final int maxFlow;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final expenseText = obscured
        ? '••••'
        : '−${MoneyUtils.format(
            item.expenseMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          )}';
    final incomeText = obscured
        ? '••••'
        : '+${MoneyUtils.format(
            item.incomeMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          )}';

    final expRatio = maxFlow > 0 ? (item.expenseMinor / maxFlow).clamp(0.0, 1.0) : 0.0;
    final incRatio = maxFlow > 0 ? (item.incomeMinor / maxFlow).clamp(0.0, 1.0) : 0.0;
    final periodLabel = 'analysis.this_period'.tr();

    return Semantics(
      label: '${item.accountName}, $periodLabel: $expenseText, $incomeText',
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
                child: Icon(
                  CategoryIconMap.accountIcon(item.accountType),
                  size: AppSpacing.iconSm,
                  color: palette.textSecondary,
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Text(
                  item.accountName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s8),
          _PairedBar(ratio: expRatio, color: palette.expense, bgColor: palette.expenseBg),
          const SizedBox(height: AppSpacing.s4),
          _PairedBar(ratio: incRatio, color: palette.income, bgColor: palette.incomeBg),
          const SizedBox(height: AppSpacing.s8),
          Wrap(
            spacing: AppSpacing.s12,
            runSpacing: AppSpacing.s4,
            children: [
              Text(
                '$periodLabel:',
                style: textTheme.labelSmall?.copyWith(color: palette.textSecondary),
              ),
              Text(
                expenseText,
                style: AppTextTheme.tabular(
                  (textTheme.labelSmall ?? const TextStyle()).copyWith(
                    color: palette.expenseText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                incomeText,
                style: AppTextTheme.tabular(
                  (textTheme.labelSmall ?? const TextStyle()).copyWith(
                    color: palette.incomeText,
                    fontWeight: FontWeight.w600,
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

class _PairedBar extends StatelessWidget {
  const _PairedBar({
    required this.ratio,
    required this.color,
    required this.bgColor,
  });

  final double ratio;
  final Color color;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return ClipRSuperellipse(
      borderRadius: AppRadius.brStadium,
      child: SizedBox(
        height: AppSpacing.s6,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: bgColor),
            if (ratio > 0)
              Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: ratio,
                  heightFactor: 1.0,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: color,
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
