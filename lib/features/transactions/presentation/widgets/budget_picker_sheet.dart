import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Sentinel wrapper so popping `null` (dismiss) is distinguishable from
/// explicitly choosing "No budget".
class BudgetPickerResult {
  const BudgetPickerResult(this.budgetId, [this.budgetName]);

  final String? budgetId;
  final String? budgetName;
}

/// Frosted bottom sheet listing active Firefly III budgets with explicit clear.
class BudgetPickerSheet extends StatelessWidget {
  const BudgetPickerSheet({
    super.key,
    required this.budgets,
    required this.selectedBudgetId,
  });

  final List<EditorBudgetOption> budgets;
  final String? selectedBudgetId;

  static Future<BudgetPickerResult?> show({
    required BuildContext context,
    required List<EditorBudgetOption> budgets,
    required String? selectedBudgetId,
  }) {
    return showModalBottomSheet<BudgetPickerResult>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BudgetPickerSheet(
        budgets: budgets,
        selectedBudgetId: selectedBudgetId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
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
                  'transactions.select_budget'.tr(),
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
                    _BudgetRow(
                      icon: Icons.block_rounded,
                      label: 'transactions.no_budget_option'.tr(),
                      isSelected: selectedBudgetId == null,
                      onTap: () => Navigator.of(context)
                          .pop(const BudgetPickerResult(null)),
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    for (final budget in budgets) ...[
                      _BudgetRow(
                        icon: Icons.pie_chart_outline_rounded,
                        label: budget.name,
                        isSelected: budget.id == selectedBudgetId,
                        onTap: () => Navigator.of(context).pop(
                          BudgetPickerResult(budget.id, budget.name),
                        ),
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

class _BudgetRow extends StatelessWidget {
  const _BudgetRow({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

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
