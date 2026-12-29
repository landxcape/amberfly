import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

String searchCategoryChipLabel(SearchState state) {
  for (final tx in state.results) {
    if (tx.categoryId == state.categoryFilter &&
        tx.categoryName != null &&
        tx.categoryName!.trim().isNotEmpty) {
      return tx.categoryName!.trim();
    }
  }
  return 'common.uncategorized'.tr();
}

String searchBudgetChipLabel(SearchState state) {
  final id = state.budgetFilter;
  for (final b in state.budgets) {
    if (b.id == id && b.name.trim().isNotEmpty) {
      return b.name.trim();
    }
  }
  for (final tx in state.results) {
    if (tx.budgetId == id &&
        tx.budgetName != null &&
        tx.budgetName!.trim().isNotEmpty) {
      return tx.budgetName!.trim();
    }
  }
  return 'transactions.budget_filter'.tr();
}

String searchDateChipLabel(SearchState state) {
  final fmt = DateFormat.MMMd();
  final start = state.startDateFilter;
  final end = state.endDateFilter;
  if (start != null && end != null) {
    final inclusiveEnd = end.subtract(const Duration(days: 1));
    return '${fmt.format(start)} – ${fmt.format(inclusiveEnd)}';
  }
  if (start != null) return '≥ ${fmt.format(start)}';
  return '< ${fmt.format(end!)}';
}

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({
    super.key,
    required this.categoryLabel,
    required this.budgetLabel,
    this.tagLabel,
    required this.showBudgetPicker,
    required this.showUnbudgetedChip,
    required this.unbudgetedOnly,
    required this.dateLabel,
    required this.typeFilter,
    required this.pendingOnly,
    required this.onClearCategory,
    required this.onClearBudget,
    required this.onOpenBudgetPicker,
    this.onClearTag,
    this.onOpenTagPicker,
    required this.onToggleUnbudgeted,
    required this.onClearDate,
    required this.onToggleType,
    required this.onTogglePending,
  });

  final String? categoryLabel;
  final String? budgetLabel;
  final String? tagLabel;
  final bool showBudgetPicker;
  final bool showUnbudgetedChip;
  final bool unbudgetedOnly;
  final String? dateLabel;
  final String? typeFilter;
  final bool pendingOnly;
  final VoidCallback onClearCategory;
  final VoidCallback onClearBudget;
  final VoidCallback onOpenBudgetPicker;
  final VoidCallback? onClearTag;
  final VoidCallback? onOpenTagPicker;
  final VoidCallback onToggleUnbudgeted;
  final VoidCallback onClearDate;
  final ValueChanged<String> onToggleType;
  final VoidCallback onTogglePending;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
        vertical: AppSpacing.s8,
      ),
      child: Row(
        children: [
          if (categoryLabel != null) ...[
            _ClearableChip(
              label: categoryLabel!,
              onDeleted: onClearCategory,
            ),
            const SizedBox(width: AppSpacing.s8),
          ],
          if (budgetLabel != null) ...[
            _ClearableChip(
              label: budgetLabel!,
              onDeleted: onClearBudget,
            ),
            const SizedBox(width: AppSpacing.s8),
          ] else if (showBudgetPicker) ...[
            _FilterChipItem(
              label: 'transactions.budget_filter'.tr(),
              selected: false,
              onTap: onOpenBudgetPicker,
            ),
            const SizedBox(width: AppSpacing.s8),
          ],
          if (showUnbudgetedChip) ...[
            _FilterChipItem(
              label: 'transactions.unbudgeted'.tr(),
              selected: unbudgetedOnly,
              onTap: onToggleUnbudgeted,
            ),
            const SizedBox(width: AppSpacing.s8),
          ],
          if (tagLabel != null && onClearTag != null) ...[
            _ClearableChip(
              label: '#$tagLabel',
              onDeleted: onClearTag!,
            ),
            const SizedBox(width: AppSpacing.s8),
          ] else if (onOpenTagPicker != null) ...[
            _FilterChipItem(
              label: 'transactions.tags_label'.tr(),
              selected: false,
              onTap: onOpenTagPicker!,
            ),
            const SizedBox(width: AppSpacing.s8),
          ],
          if (dateLabel != null) ...[
            _ClearableChip(
              label: dateLabel!,
              onDeleted: onClearDate,
            ),
            const SizedBox(width: AppSpacing.s8),
          ],
          _FilterChipItem(
            label: 'transactions.type_withdrawal'.tr(),
            selected: typeFilter == TransactionTypes.withdrawal,
            onTap: () => onToggleType(TransactionTypes.withdrawal),
          ),
          const SizedBox(width: AppSpacing.s8),
          _FilterChipItem(
            label: 'transactions.type_deposit'.tr(),
            selected: typeFilter == TransactionTypes.deposit,
            onTap: () => onToggleType(TransactionTypes.deposit),
          ),
          const SizedBox(width: AppSpacing.s8),
          _FilterChipItem(
            label: 'transactions.type_transfer'.tr(),
            selected: typeFilter == TransactionTypes.transfer,
            onTap: () => onToggleType(TransactionTypes.transfer),
          ),
          const SizedBox(width: AppSpacing.s8),
          _FilterChipItem(
            label: 'transactions.pending_only'.tr(),
            selected: pendingOnly,
            onTap: onTogglePending,
          ),
        ],
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        shape: const StadiumBorder(),
        checkmarkColor: palette.accentText,
        side: selected
            ? BorderSide.none
            : BorderSide(
                color: palette.border.withValues(alpha: 0.45),
                width: AppSpacing.hairlineBorder,
              ),
        selectedColor: palette.accentContainer,
        backgroundColor: palette.surface,
        labelStyle: textTheme.labelMedium?.copyWith(
          color: selected ? palette.accentText : palette.textPrimary,
        ),
      ),
    );
  }
}

class _ClearableChip extends StatelessWidget {
  const _ClearableChip({
    required this.label,
    required this.onDeleted,
  });

  final String label;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: true,
      label: label,
      child: InputChip(
        label: Text(label),
        selected: true,
        onDeleted: onDeleted,
        deleteIconColor: palette.accentText,
        checkmarkColor: palette.accentText,
        shape: const StadiumBorder(),
        side: BorderSide.none,
        selectedColor: palette.accentContainer,
        backgroundColor: palette.surface,
        labelStyle: textTheme.labelMedium?.copyWith(
          color: palette.accentText,
        ),
      ),
    );
  }
}
