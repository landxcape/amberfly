import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AccountsHeroCard extends StatelessWidget {
  const AccountsHeroCard({
    super.key,
    required this.summary,
    this.obscured = false,
  });

  final AccountsSummaryEntity summary;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final onContainer = Theme.of(context).colorScheme.onPrimaryContainer;

    return SizedBox(
      width: double.infinity,
      child: GrainSurface(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s20,
          AppSpacing.s16,
          AppSpacing.s20,
          AppSpacing.s12,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.accentContainer,
            Color.lerp(palette.accentContainer, palette.secondary, 0.08)!,
          ],
        ),
        borderRadius: AppRadius.br24,
        borderSide: BorderSide(
          color: palette.border.withValues(alpha: 0.45),
          width: AppSpacing.hairlineBorder,
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'accounts.net_worth'.tr(),
            style: textTheme.labelMedium?.copyWith(
              color: onContainer.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          AmountText(
            amountMinor: summary.netWorthMinor,
            currencyCode: summary.currencyCode,
            currencySymbol: summary.currencySymbol,
            decimalPlaces: summary.decimalPlaces,
            obscured: obscured,
            style: textTheme.displaySmall?.copyWith(
              color: onContainer,
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          Divider(
            height: AppSpacing.hairlineBorder,
            color: onContainer.withValues(alpha: 0.16),
          ),
          const SizedBox(height: AppSpacing.s8),
          Row(
            children: [
              Expanded(
                child: _FlowMetricBlock(
                  icon: Icons.south_east_rounded,
                  label: 'account_detail.expense_so_far'.tr(),
                  amountMinor: summary.allTimeExpenseMinor,
                  currencyCode: summary.currencyCode,
                  currencySymbol: summary.currencySymbol,
                  decimalPlaces: summary.decimalPlaces,
                  obscured: obscured,
                  accentColor: palette.expenseText,
                  labelColor: onContainer.withValues(alpha: 0.8),
                ),
              ),
              Container(
                width: AppSpacing.hairlineBorder,
                height: AppSpacing.s24,
                margin: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
                color: onContainer.withValues(alpha: 0.16),
              ),
              Expanded(
                child: _FlowMetricBlock(
                  icon: Icons.north_east_rounded,
                  label: 'account_detail.income_so_far'.tr(),
                  amountMinor: summary.allTimeIncomeMinor,
                  currencyCode: summary.currencyCode,
                  currencySymbol: summary.currencySymbol,
                  decimalPlaces: summary.decimalPlaces,
                  obscured: obscured,
                  accentColor: palette.incomeText,
                  labelColor: onContainer.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

class _FlowMetricBlock extends StatelessWidget {
  const _FlowMetricBlock({
    required this.icon,
    required this.label,
    required this.amountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    required this.accentColor,
    required this.labelColor,
  });

  final IconData icon;
  final String label;
  final int amountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final Color accentColor;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: AppSpacing.iconXs, color: accentColor),
            const SizedBox(width: AppSpacing.s4),
            Expanded(
              child: Text(
                label,
                style: textTheme.labelSmall?.copyWith(color: labelColor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s4),
        AmountText(
          amountMinor: amountMinor,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          decimalPlaces: decimalPlaces,
          obscured: obscured,
          style: textTheme.titleMedium?.copyWith(color: accentColor),
        ),
      ],
    );
  }
}
