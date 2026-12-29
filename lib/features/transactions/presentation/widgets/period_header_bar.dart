import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/period_nav_row.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Shared `< Period >` selector + Display Options button + 3-column
/// `EXPENSE | INCOME | TOTAL` summary bar for Records and Analysis screens.
class PeriodHeaderBar extends StatelessWidget {
  const PeriodHeaderBar({
    super.key,
    required this.period,
    required this.expenseMinor,
    required this.incomeMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    this.carryOverMinor = 0,
    this.showTotal = true,
    this.carryOver = false,
    this.obscured = false,
    this.onPrevious,
    this.onNext,
    this.onPeriodTap,
    this.onJumpToCurrent,
    this.onDisplayOptionsTap,
  });

  final PeriodRange period;
  final int expenseMinor;
  final int incomeMinor;
  final int carryOverMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool showTotal;
  final bool carryOver;
  final bool obscured;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onPeriodTap;
  final VoidCallback? onJumpToCurrent;
  final VoidCallback? onDisplayOptionsTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final showCarryOverRow = carryOver && period.start != null;
    final totalMinor =
        incomeMinor - expenseMinor + (showCarryOverRow ? carryOverMinor : 0);

    final dividerColor = palette.border.withValues(alpha: 0.45);

    return RefractGlass.chrome(
      color: palette.bg,
      borderRadius: const BorderRadius.all(Radius.circular(18)),
      showShadow: false,
      child: Column(
        children: [
          PeriodNavRow(
            period: period,
            onPrevious: onPrevious,
            onNext: onNext,
            onPeriodTap: onPeriodTap,
            onJumpToCurrent: onJumpToCurrent,
            trailing: onDisplayOptionsTap == null
                ? null
                : IconButton(
                    onPressed: onDisplayOptionsTap,
                    tooltip: 'transactions.display_options'.tr(),
                    constraints: const BoxConstraints(
                      minWidth: AppSpacing.minTouchTarget,
                      minHeight: AppSpacing.minTouchTarget,
                    ),
                    icon: Icon(
                      Icons.tune_rounded,
                      size: AppSpacing.iconSm,
                      color: palette.accentText,
                    ),
                  ),
          ),
          Divider(
            color: dividerColor,
            height: AppSpacing.hairlineBorder,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _SummaryColumn(
                    label: 'transactions.expense_upper'.tr(),
                    amountMinor: expenseMinor.abs(),
                    currencyCode: currencyCode,
                    currencySymbol: currencySymbol,
                    decimalPlaces: decimalPlaces,
                    transactionType: 'withdrawal',
                    obscured: obscured,
                  ),
                ),
                _VerticalRule(color: dividerColor),
                Expanded(
                  child: _SummaryColumn(
                    label: 'transactions.income_upper'.tr(),
                    amountMinor: incomeMinor.abs(),
                    currencyCode: currencyCode,
                    currencySymbol: currencySymbol,
                    decimalPlaces: decimalPlaces,
                    transactionType: 'deposit',
                    obscured: obscured,
                  ),
                ),
                if (showTotal) ...[
                  _VerticalRule(color: dividerColor),
                  Expanded(
                    child: _SummaryColumn(
                      label: showCarryOverRow
                          ? '${'transactions.total_upper'.tr()}*'
                          : 'transactions.total_upper'.tr(),
                      amountMinor: totalMinor,
                      currencyCode: currencyCode,
                      currencySymbol: currencySymbol,
                      decimalPlaces: decimalPlaces,
                      showSign: true,
                      obscured: obscured,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (showCarryOverRow) ...[
            Divider(
              color: dividerColor,
              height: AppSpacing.hairlineBorder,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s6,
              ),
              child: Row(
                children: [
                  Text(
                    'transactions.period_carry_over'.tr(),
                    style: textTheme.labelMedium?.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  AmountText(
                    amountMinor: carryOverMinor,
                    currencyCode: currencyCode,
                    currencySymbol: currencySymbol,
                    decimalPlaces: decimalPlaces,
                    showSign: true,
                    obscured: obscured,
                    useSemanticColor: true,
                    style: textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _VerticalRule extends StatelessWidget {
  const _VerticalRule({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.hairlineBorder,
      height: AppSpacing.s24,
      color: color,
    );
  }
}

class _SummaryColumn extends StatelessWidget {
  const _SummaryColumn({
    required this.label,
    required this.amountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    this.transactionType,
    this.showSign = false,
  });

  final String label;
  final int amountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final String? transactionType;
  final bool showSign;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall?.copyWith(
              color: palette.textSecondary,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          AmountText(
            amountMinor: amountMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
            transactionType: transactionType,
            showSign: showSign,
            obscured: obscured,
            useSemanticColor: true,
            style: textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}
