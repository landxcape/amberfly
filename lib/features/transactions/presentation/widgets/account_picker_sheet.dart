import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Sentinel wrapper so popping `null` (dismiss) is distinguishable from
/// explicitly choosing "No account".
class AccountPickerResult {
  const AccountPickerResult(this.accountId);
  final String? accountId;
}

/// Tall frosted bottom sheet showing accounts with live right-aligned tabular balances.
class AccountPickerSheet extends StatelessWidget {
  const AccountPickerSheet({
    super.key,
    required this.title,
    required this.accounts,
    required this.selectedAccountId,
    this.excludedAccountId,
  });

  final String title;
  final List<EditorAccountOption> accounts;
  final String? selectedAccountId;
  final String? excludedAccountId;

  static Future<AccountPickerResult?> show({
    required BuildContext context,
    required String title,
    required List<EditorAccountOption> accounts,
    required String? selectedAccountId,
    String? excludedAccountId,
  }) {
    return showModalBottomSheet<AccountPickerResult>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => AccountPickerSheet(
        title: title,
        accounts: accounts,
        selectedAccountId: selectedAccountId,
        excludedAccountId: excludedAccountId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final filtered = excludedAccountId == null
        ? accounts
        : accounts.where((a) => a.id != excludedAccountId).toList();
    return FloatingGrainSheet(
      maxHeightFactor: 0.72,
      child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenHorizontal,
                  AppSpacing.s16,
                  AppSpacing.screenHorizontal,
                  AppSpacing.s12,
                ),
                child: Text(
                  title,
                  style: textTheme.titleLarge?.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
              ),
              Divider(
                height: AppSpacing.hairlineBorder,
                thickness: AppSpacing.hairlineBorder,
                color: palette.border.withValues(alpha: 0.45),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s12,
                    vertical: AppSpacing.s8,
                  ),
                  children: [
                    _AccountRow(
                      icon: Icons.block_rounded,
                      label: 'transactions.no_account_option'.tr(),
                      isSelected: selectedAccountId == null,
                      onTap: () => Navigator.of(context)
                          .pop(const AccountPickerResult(null)),
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    for (final account in filtered) ...[
                      _AccountRow(
                        icon: CategoryIconMap.accountIcon(account.type),
                        label: account.name,
                        account: account,
                        isSelected: account.id == selectedAccountId,
                        onTap: () => Navigator.of(context)
                            .pop(AccountPickerResult(account.id)),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                    ],
                  ],
                ),
              ),
            ],
          ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.account,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final EditorAccountOption? account;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: Material(
        color: isSelected ? palette.accentContainer : AppColors.transparent,
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
        child: InkWell(
          onTap: onTap,
          customBorder: const RoundedSuperellipseBorder(
            borderRadius: AppRadius.br12,
          ),
          child: Container(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTouchTarget,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            child: Row(
              children: [
                Container(
                  width: AppSpacing.s40,
                  height: AppSpacing.s40,
                  decoration: ShapeDecoration(
                    color: isSelected
                        ? AppColors.transparent
                        : palette.raisedSurface,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: AppSpacing.iconMd,
                    color: isSelected
                        ? palette.accentText
                        : palette.textSecondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyLarge?.copyWith(
                      color: isSelected
                          ? palette.accentText
                          : palette.textPrimary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
                if (account != null) ...[
                  const SizedBox(width: AppSpacing.s12),
                  AmountText(
                    amountMinor: account!.currentBalanceMinor,
                    currencyCode: account!.currencyCode,
                    currencySymbol: account!.currencySymbol,
                    decimalPlaces: account!.currencyDecimalPlaces,
                    style: textTheme.labelLarge?.copyWith(
                      color: account!.currentBalanceMinor < 0
                          ? palette.expenseText
                          : palette.textPrimary,
                    ),
                  ),
                ],
                if (isSelected) ...[
                  const SizedBox(width: AppSpacing.s8),
                  Icon(
                    Icons.check_rounded,
                    size: AppSpacing.iconSm,
                    color: palette.accentText,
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
