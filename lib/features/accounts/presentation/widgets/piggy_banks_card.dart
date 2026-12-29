import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

export 'package:amberfly/features/accounts/domain/entities/account_entity.dart'
    show PiggyBankSummaryItem;

/// Compact read-only card listing active piggy banks. Hidden when empty.
class PiggyBanksCard extends StatelessWidget {
  const PiggyBanksCard({
    super.key,
    required this.piggyBanks,
    this.obscured = false,
  });

  final List<PiggyBankSummaryItem> piggyBanks;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final activeItems = piggyBanks.where((p) => p.active).toList();
    if (activeItems.isEmpty) return const SizedBox.shrink();

    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br20,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.savings_outlined,
                  size: AppSpacing.iconSm,
                  color: palette.accentText,
                ),
                const SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: Text(
                    'accounts.piggy_banks_title'.tr(),
                    style: textTheme.labelMedium?.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            for (var i = 0; i < activeItems.length; i++) ...[
              if (i > 0) ...[
                const SizedBox(height: AppSpacing.s12),
                Divider(
                  height: AppSpacing.hairlineBorder,
                  color: palette.border.withValues(alpha: 0.45),
                ),
                const SizedBox(height: AppSpacing.s12),
              ],
              _PiggyBankRow(
                item: activeItems[i],
                obscured: obscured,
              ),
            ],
          ],
        ),
    );
  }
}

class _PiggyBankRow extends StatelessWidget {
  const _PiggyBankRow({
    required this.item,
    required this.obscured,
  });

  final PiggyBankSummaryItem item;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final linkedAccount = item.accountName;
    final percentLabel = obscured ? '••%' : '${item.displayPercent}%';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                item.name,
                style: textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppSpacing.s8),
            Text(
              percentLabel,
              style: textTheme.labelMedium?.copyWith(
                color: palette.accentText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        if (linkedAccount != null && linkedAccount.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.s2),
          Text(
            linkedAccount,
            style: textTheme.labelSmall?.copyWith(
              color: palette.textTertiary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        const SizedBox(height: AppSpacing.s8),
        ClipRSuperellipse(
          borderRadius: AppRadius.brStadium,
          child: LinearProgressIndicator(
            value: obscured ? 0.0 : item.progressFraction,
            minHeight: AppSpacing.s4 + AppSpacing.s2,
            backgroundColor: palette.raisedSurface,
            color: palette.accent,
          ),
        ),
        const SizedBox(height: AppSpacing.s4),
        Row(
          children: [
            AmountText(
              amountMinor: item.currentAmountMinor,
              currencyCode: item.currencyCode,
              currencySymbol: item.currencySymbol,
              decimalPlaces: item.currencyDecimalPlaces,
              obscured: obscured,
              style: textTheme.labelSmall?.copyWith(
                color: palette.textPrimary,
              ),
            ),
            Text(
              ' / ',
              style: textTheme.labelSmall?.copyWith(
                color: palette.textTertiary,
              ),
            ),
            Flexible(
              child: AmountText(
                amountMinor: item.targetAmountMinor,
                currencyCode: item.currencyCode,
                currencySymbol: item.currencySymbol,
                decimalPlaces: item.currencyDecimalPlaces,
                obscured: obscured,
                style: textTheme.labelSmall?.copyWith(
                  color: palette.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
