import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class LedgerFilterBar extends StatelessWidget {
  const LedgerFilterBar({
    super.key,
    required this.searchController,
    required this.filter,
    required this.onSearchChanged,
    required this.onTypeChanged,
    required this.onClearFilters,
  });

  final TextEditingController searchController;
  final TransactionFilter filter;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String?> onTypeChanged;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final hasQuery = (filter.query ?? '').trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: searchController,
          onChanged: onSearchChanged,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'transactions.search_hint'.tr(),
            prefixIcon: const Icon(
              Icons.search_rounded,
              size: AppSpacing.iconMd,
            ),
            suffixIcon: hasQuery
                ? Semantics(
                    button: true,
                    label: 'common.clear'.tr(),
                    child: IconButton(
                      onPressed: () {
                        searchController.clear();
                        onSearchChanged('');
                      },
                      icon: const Icon(
                        Icons.close_rounded,
                        size: AppSpacing.iconSm,
                      ),
                    ),
                  )
                : null,
            filled: true,
            fillColor: palette.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            border: OutlineInputBorder(
              borderRadius: AppRadius.brStadium,
              borderSide: BorderSide(
                color: palette.border.withValues(alpha: 0.45),
                width: AppSpacing.hairlineBorder,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.brStadium,
              borderSide: BorderSide(
                color: palette.border.withValues(alpha: 0.45),
                width: AppSpacing.hairlineBorder,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.brStadium,
              borderSide: BorderSide(
                color: palette.accentText,
                width: AppSpacing.hairlineBorder * 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _TypeFilterChip(
                label: 'transactions.filter_all'.tr(),
                selected: filter.type == null,
                onSelected: () => onTypeChanged(null),
              ),
              const SizedBox(width: AppSpacing.s8),
              _TypeFilterChip(
                label: 'transactions.type_withdrawal'.tr(),
                selected: filter.type == TransactionTypes.withdrawal,
                onSelected: () => onTypeChanged(TransactionTypes.withdrawal),
              ),
              const SizedBox(width: AppSpacing.s8),
              _TypeFilterChip(
                label: 'transactions.type_deposit'.tr(),
                selected: filter.type == TransactionTypes.deposit,
                onSelected: () => onTypeChanged(TransactionTypes.deposit),
              ),
              const SizedBox(width: AppSpacing.s8),
              _TypeFilterChip(
                label: 'transactions.type_transfer'.tr(),
                selected: filter.type == TransactionTypes.transfer,
                onSelected: () => onTypeChanged(TransactionTypes.transfer),
              ),
              if (filter.hasActiveFilters) ...[
                const SizedBox(width: AppSpacing.s8),
                ActionChip(
                  onPressed: () {
                    searchController.clear();
                    onClearFilters();
                  },
                  shape: const StadiumBorder(),
                  avatar: const Icon(
                    Icons.filter_alt_off_outlined,
                    size: AppSpacing.iconXs,
                  ),
                  label: Text('transactions.clear_filters'.tr()),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _TypeFilterChip extends StatelessWidget {
  const _TypeFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
      shape: const StadiumBorder(),
      showCheckmark: false,
      selectedColor: palette.accentContainer,
      backgroundColor: palette.surface,
      side: selected
          ? BorderSide.none
          : BorderSide(
              color: palette.border.withValues(alpha: 0.45),
              width: AppSpacing.hairlineBorder,
            ),
      labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: selected ? palette.accentText : palette.textSecondary,
          ),
    );
  }
}
