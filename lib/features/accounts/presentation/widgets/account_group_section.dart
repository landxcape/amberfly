import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AccountGroupSection extends StatelessWidget {
  const AccountGroupSection({
    super.key,
    required this.title,
    required this.accounts,
    required this.onAccountTap,
    this.obscured = false,
  });

  final String title;
  final List<AccountEntity> accounts;
  final ValueChanged<AccountEntity> onAccountTap;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.s4,
            bottom: AppSpacing.s8,
          ),
          child: Text(
            title,
            style: textTheme.labelMedium?.copyWith(
              color: palette.textSecondary,
            ),
          ),
        ),
        Column(
          children: [
            for (var i = 0; i < accounts.length; i++) ...[
              _AccountRow(
                account: accounts[i],
                obscured: obscured,
                onTap: () => onAccountTap(accounts[i]),
              ),
              if (i < accounts.length - 1)
                Divider(
                  height: AppSpacing.hairlineBorder,
                  indent: AppSpacing.s16,
                  endIndent: AppSpacing.s16,
                  color: palette.border.withValues(alpha: 0.45),
                ),
            ],
          ],
        ),
      ],
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.account,
    required this.obscured,
    required this.onTap,
  });

  final AccountEntity account;
  final bool obscured;
  final VoidCallback onTap;

  static String? _nativeRoleLabel(String? role) {
    return switch (role) {
      'savingAsset' => 'accounts.native_role_saving'.tr(),
      'ccAsset' => 'accounts.native_role_cc'.tr(),
      'cashWalletAsset' => 'accounts.native_role_cash'.tr(),
      _ => null,
    };
  }

  static String? _captionText(AccountEntity account) {
    final roleLabel = _nativeRoleLabel(account.accountRole);
    final excludedLabel =
        account.includeNetWorth ? null : 'accounts.excluded_from_nw'.tr();
    if (roleLabel != null && excludedLabel != null) {
      return '$roleLabel · $excludedLabel';
    }
    return roleLabel ?? excludedLabel;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconData = CategoryIconMap.accountIcon(account.type);
    final isSecondaryGroup =
        account.type == FireflyAccountTypes.liability ||
        account.type == FireflyAccountTypes.liabilities ||
        account.type == FireflyAccountTypes.expense ||
        account.type == FireflyAccountTypes.revenue;
    final badgeBg = isSecondaryGroup
        ? palette.secondary.withValues(alpha: isDark ? 0.18 : 0.14)
        : palette.accentContainer;
    final badgeFg = isSecondaryGroup
        ? AppColors.ensureContrast(
            palette.secondary,
            Color.alphaBlend(badgeBg, palette.bg),
            lighten: isDark,
          )
        : palette.accentText;

    return Semantics(
      button: true,
      label: account.name,
      hint: 'account_detail.view_history'.tr(),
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
                SizedBox(
                  width: AppSpacing.s40,
                  height: AppSpacing.s40,
                  child: GrainSurface(
                    color: badgeBg,
                    borderRadius: AppRadius.br12,
                    grainStrength: 0.03,
                    child: Center(
                      child: Icon(
                        iconData,
                        size: AppSpacing.iconMd,
                        color: badgeFg,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.name,
                        style: textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (_captionText(account) case final caption?) ...[
                        const SizedBox(height: AppSpacing.s2),
                        Text(
                          caption,
                          style: textTheme.labelSmall?.copyWith(
                            color: palette.textTertiary,
                          ),
                        ),
                      ],
                      if (account.pendingDeltaMinor != 0) ...[
                        const SizedBox(height: AppSpacing.s4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: AppSpacing.iconXs,
                              color: palette.pendingText,
                            ),
                            const SizedBox(width: AppSpacing.s2),
                            AmountText(
                              amountMinor: account.pendingDeltaMinor,
                              currencyCode: account.currencyCode,
                              currencySymbol: account.currencySymbol,
                              decimalPlaces: account.currencyDecimalPlaces,
                              showSign: true,
                              obscured: obscured,
                              style: textTheme.labelSmall?.copyWith(
                                color: palette.pendingText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
                AmountText(
                  amountMinor: account.liveBalanceMinor,
                  currencyCode: account.currencyCode,
                  currencySymbol: account.currencySymbol,
                  decimalPlaces: account.currencyDecimalPlaces,
                  obscured: obscured,
                  useSemanticColor: account.liveBalanceMinor < 0,
                  style: textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
