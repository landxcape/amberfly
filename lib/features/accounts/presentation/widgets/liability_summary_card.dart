import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Compact read-only card pairing an off-NW `liability` account with a
/// matching off-NW `savingAsset` nominee/escrow account.
class LiabilitySummaryCard extends StatelessWidget {
  const LiabilitySummaryCard({
    super.key,
    required this.nominee,
    required this.liability,
    this.nextDueDate,
    this.obscured = false,
  });

  final AccountEntity nominee;
  final AccountEntity liability;
  final DateTime? nextDueDate;
  final bool obscured;

  /// Pairs an off-NW `liability` with an off-NW `savingAsset`.
  /// Prefers a pair sharing name tokens; falls back to the sole pair only when
  /// exactly one of each exists so unrelated savings accounts never mis-pair.
  static ({AccountEntity nominee, AccountEntity liability})? findPair(
    List<AccountEntity> accounts,
  ) {
    final liabilities = <AccountEntity>[];
    final nominees = <AccountEntity>[];
    for (final account in accounts) {
      if (!account.active || account.includeNetWorth) continue;
      final isLiability = account.type == FireflyAccountTypes.liability ||
          account.type == FireflyAccountTypes.liabilities;
      if (isLiability) {
        liabilities.add(account);
      } else if (account.accountRole == 'savingAsset') {
        nominees.add(account);
      }
    }
    if (liabilities.isEmpty || nominees.isEmpty) return null;

    for (final liability in liabilities) {
      final liabilityTokens = _nameTokens(liability.name);
      if (liabilityTokens.isEmpty) continue;
      for (final nominee in nominees) {
        final nomineeTokens = _nameTokens(nominee.name);
        if (liabilityTokens.any(nomineeTokens.contains)) {
          return (nominee: nominee, liability: liability);
        }
      }
    }

    if (liabilities.length == 1 && nominees.length == 1) {
      return (nominee: nominees.first, liability: liabilities.first);
    }
    return null;
  }

  static Set<String> _nameTokens(String raw) {
    const ignored = <String>{'account', 'nominee', 'savings', 'saving', 'the', 'and', 'for'};
    final result = <String>{};
    for (final part in raw.toLowerCase().split(RegExp(r'[^a-z0-9]+'))) {
      if (part.length < 3 || ignored.contains(part)) continue;
      if (RegExp(r'^\d+$').hasMatch(part)) continue;
      result.add(part);
    }
    return result;
  }

  /// `|principal| - nominee`.
  static int effectiveNetPayoffMinor({
    required AccountEntity liability,
    required AccountEntity nominee,
  }) {
    return liability.liveBalanceMinor.abs() - nominee.liveBalanceMinor;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final netPayoffMinor = effectiveNetPayoffMinor(
      liability: liability,
      nominee: nominee,
    );
    final dueDate = nextDueDate;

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
                  Icons.account_balance_rounded,
                  size: AppSpacing.iconSm,
                  color: palette.accentText,
                ),
                const SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: Text(
                    'accounts.loan_summary_title'.tr(),
                    style: textTheme.labelMedium?.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            _SummaryRow(
              label: nominee.name,
              amountMinor: nominee.liveBalanceMinor,
              currencyCode: nominee.currencyCode,
              currencySymbol: nominee.currencySymbol,
              decimalPlaces: nominee.currencyDecimalPlaces,
              obscured: obscured,
              useSemanticColor: false,
            ),
            const SizedBox(height: AppSpacing.s8),
            _SummaryRow(
              label: liability.name,
              amountMinor: liability.liveBalanceMinor,
              currencyCode: liability.currencyCode,
              currencySymbol: liability.currencySymbol,
              decimalPlaces: liability.currencyDecimalPlaces,
              obscured: obscured,
              useSemanticColor: liability.liveBalanceMinor < 0,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
              child: Divider(
                height: AppSpacing.hairlineBorder,
                color: palette.border.withValues(alpha: 0.45),
              ),
            ),
            _SummaryRow(
              label: 'accounts.loan_net_payoff'.tr(),
              amountMinor: netPayoffMinor,
              currencyCode: liability.currencyCode,
              currencySymbol: liability.currencySymbol,
              decimalPlaces: liability.currencyDecimalPlaces,
              obscured: obscured,
              useSemanticColor: false,
              emphasize: true,
            ),
            if (dueDate != null) ...[
              const SizedBox(height: AppSpacing.s8),
              Row(
                children: [
                  Icon(
                    Icons.event_rounded,
                    size: AppSpacing.iconXs,
                    color: palette.textTertiary,
                  ),
                  const SizedBox(width: AppSpacing.s4),
                  Text(
                    'accounts.loan_next_due'.tr(
                      namedArgs: {
                        'date': DateFormat.yMMMd().format(dueDate.toLocal()),
                      },
                    ),
                    style: textTheme.labelSmall?.copyWith(
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.amountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    required this.useSemanticColor,
    this.emphasize = false,
  });

  final String label;
  final int amountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final bool useSemanticColor;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final labelStyle = emphasize
        ? textTheme.bodyMedium?.copyWith(
            color: palette.textPrimary,
            fontWeight: FontWeight.w600,
          )
        : textTheme.bodySmall?.copyWith(color: palette.textSecondary);
    final amountStyle = emphasize
        ? textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)
        : textTheme.bodyMedium;

    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: labelStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: AppSpacing.s8),
        AmountText(
          amountMinor: amountMinor,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          decimalPlaces: decimalPlaces,
          obscured: obscured,
          useSemanticColor: useSemanticColor,
          style: amountStyle,
        ),
      ],
    );
  }
}
