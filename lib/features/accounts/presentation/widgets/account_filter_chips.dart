import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AccountFilterChips extends StatelessWidget {
  const AccountFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  final AccountFilter selectedFilter;
  final ValueChanged<AccountFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
      child: Row(
        children: [
          for (final filter in AccountFilter.values) ...[
            Semantics(
              button: true,
              selected: selectedFilter == filter,
              label: _labelFor(filter),
              child: ChoiceChip(
                label: Text(_labelFor(filter)),
                selected: selectedFilter == filter,
                onSelected: (_) => onSelected(filter),
                shape: const StadiumBorder(),
                showCheckmark: false,
                selectedColor: palette.accentContainer,
                labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: selectedFilter == filter
                          ? palette.accentText
                          : palette.textSecondary,
                    ),
                side: BorderSide.none,
                backgroundColor: AppColors.transparent,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s12,
                  vertical: AppSpacing.s4,
                ),
              ),
            ),
            if (filter != AccountFilter.values.last) const SizedBox(width: AppSpacing.s4),
          ],
        ],
      ),
    );
  }

  static String _labelFor(AccountFilter filter) {
    return switch (filter) {
      AccountFilter.myAccounts => 'accounts.filter_my_accounts'.tr(),
      AccountFilter.all => 'accounts.filter_all'.tr(),
      AccountFilter.assets => 'accounts.filter_assets'.tr(),
      AccountFilter.liabilities => 'accounts.filter_liabilities'.tr(),
      AccountFilter.expenses => 'accounts.filter_expenses'.tr(),
      AccountFilter.revenue => 'accounts.filter_revenue'.tr(),
    };
  }
}
