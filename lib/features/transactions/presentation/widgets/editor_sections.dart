import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_state.dart';
import 'package:amberfly/features/transactions/presentation/widgets/calculator_keypad.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refract_glass/refract_glass.dart';

part 'editor_input_sections.dart';
part 'editor_metadata_strip.dart';
part 'editor_picker_sections.dart';
part 'editor_split_lines_section.dart';

class EditorTopBar extends StatelessWidget {
  const EditorTopBar({
    super.key,
    required this.isSubmitting,
    required this.saveEnabled,
    required this.onCancel,
    required this.onSave,
    this.saveHighlighted,
    this.onDelete,
    this.typeSelector,
  });

  final bool isSubmitting;
  final bool saveEnabled;
  final bool? saveHighlighted;
  final VoidCallback onCancel;
  final VoidCallback onSave;
  final VoidCallback? onDelete;
  final Widget? typeSelector;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isHighlighted = saveHighlighted ?? saveEnabled;

    return SizedBox(
      height: AppSpacing.minTouchTarget,
      child: Row(
        children: [
          Semantics(
            button: true,
            label: 'transactions.cancel_upper'.tr(),
            child: IconButton(
              onPressed: isSubmitting ? null : onCancel,
              tooltip: 'transactions.cancel_upper'.tr(),
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minTouchTarget,
                minHeight: AppSpacing.minTouchTarget,
              ),
              icon: Icon(
                Icons.close_rounded,
                size: AppSpacing.iconMd,
                color: palette.textSecondary,
              ),
            ),
          ),
          if (typeSelector != null) ...[
            const SizedBox(width: AppSpacing.s4),
            Expanded(child: typeSelector!),
            const SizedBox(width: AppSpacing.s4),
          ] else
            const Spacer(),
          if (onDelete != null && typeSelector == null)
            Semantics(
              button: true,
              label: 'common.delete'.tr(),
              child: IconButton(
                onPressed: isSubmitting ? null : onDelete,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: AppSpacing.iconMd,
                  color: palette.expenseText,
                ),
                constraints: const BoxConstraints(
                  minWidth: AppSpacing.minTouchTarget,
                  minHeight: AppSpacing.minTouchTarget,
                ),
              ),
            ),
          Semantics(
            button: true,
            enabled: saveEnabled,
            label: 'transactions.save_upper'.tr(),
            child: InkWell(
              onTap: saveEnabled ? onSave : null,
              customBorder: const RoundedSuperellipseBorder(
                borderRadius: AppRadius.br12,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: AppSpacing.minTouchTarget,
                  minHeight: AppSpacing.minTouchTarget,
                ),
                child: Center(
                  child: AnimatedContainer(
                    duration: AppMotion.durationFor(context, AppMotion.quick),
                    width: 36,
                    height: 36,
                    decoration: ShapeDecoration(
                      color: isHighlighted
                          ? palette.accentContainer
                          : palette.raisedSurface,
                      shape: RoundedSuperellipseBorder(
                        borderRadius: AppRadius.br12,
                        side: BorderSide(
                          color: isHighlighted
                              ? palette.accentText.withValues(alpha: 0.25)
                              : palette.border.withValues(alpha: 0.35),
                          width: AppSpacing.hairlineBorder,
                        ),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: isSubmitting
                        ? SizedBox(
                            width: AppSpacing.iconSm,
                            height: AppSpacing.iconSm,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: palette.accentText,
                            ),
                          )
                        : Icon(
                            Icons.check_rounded,
                            size: AppSpacing.iconMd,
                            color: isHighlighted
                                ? palette.accentText
                                : palette.textTertiary,
                          ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EditorTypeSegmentSelector extends StatelessWidget {
  const EditorTypeSegmentSelector({
    super.key,
    required this.selectedType,
    required this.onChanged,
    this.enabled = true,
  });

  final String selectedType;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final items = <(String, String)>[
      (TransactionTypes.deposit, 'transactions.income_upper'.tr()),
      (TransactionTypes.withdrawal, 'transactions.expense_upper'.tr()),
      (TransactionTypes.transfer, 'transactions.transfer_upper'.tr()),
    ];

    return Row(
      children: items.map((entry) {
        final isSelected = selectedType == entry.$1;
        final activeFg = switch (entry.$1) {
          TransactionTypes.deposit => palette.incomeText,
          TransactionTypes.transfer => palette.transferText,
          _ => palette.expenseText,
        };
        return Expanded(
          child: Semantics(
            button: true,
            selected: isSelected,
            enabled: enabled,
            label: entry.$2,
            child: InkWell(
              onTap: enabled ? () => onChanged(entry.$1) : null,
              borderRadius: AppRadius.br12,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.minTouchTarget,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      entry.$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color:
                                isSelected ? activeFg : palette.textSecondary,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    AnimatedContainer(
                      duration: AppMotion.durationFor(context, AppMotion.quick),
                      curve: AppMotion.curve,
                      height: 2,
                      width: isSelected ? 22 : 0,
                      decoration: ShapeDecoration(
                        color: isSelected ? activeFg : AppColors.transparent,
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class EditorAmountDisplayRow extends StatelessWidget {
  const EditorAmountDisplayRow({
    super.key,
    required this.currencySymbol,
    required this.expression,
    required this.isPlaceholder,
    required this.type,
    this.errorText,
    this.foreignBadge,
    this.onCurrencyTap,
    this.onBackspace,
    this.onClear,
  });

  final String currencySymbol;
  final String expression;
  final bool isPlaceholder;
  final String type;
  final String? errorText;
  final String? foreignBadge;
  final VoidCallback? onCurrencyTap;
  final VoidCallback? onBackspace;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final accentColor = switch (type) {
      TransactionTypes.deposit => palette.incomeText,
      TransactionTypes.transfer => palette.transferText,
      _ => palette.expenseText,
    };

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final heroBg = Color.lerp(
      palette.surface,
      palette.accentContainer,
      isDark ? 0.40 : 0.55,
    )!;

    return GrainSurface(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s8,
      ),
      color: heroBg,
      borderRadius: AppRadius.br16,
      borderSide: BorderSide(
        color: errorText != null
            ? palette.expenseText
            : palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      grainStrength: 0.03,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              InkWell(
                onTap: onCurrencyTap,
                borderRadius: AppRadius.br12,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s4,
                    vertical: AppSpacing.s2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        currencySymbol,
                        style: textTheme.titleLarge?.copyWith(
                          color: accentColor,
                        ),
                      ),
                      if (onCurrencyTap != null) ...[
                        const SizedBox(width: AppSpacing.s2),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: accentColor.withValues(alpha: 0.75),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (foreignBadge != null) ...[
                const SizedBox(width: AppSpacing.s4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s6,
                    vertical: AppSpacing.s2,
                  ),
                  decoration: ShapeDecoration(
                    color: palette.accentContainer,
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    foreignBadge!,
                    style: textTheme.labelSmall?.copyWith(
                      color: palette.accentText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  label: '${'transactions.amount_label'.tr()}: $expression',
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text(
                      expression,
                      maxLines: 1,
                      textAlign: TextAlign.right,
                      style: AppTextTheme.tabular(
                        (textTheme.displaySmall ?? const TextStyle()).copyWith(
                          color: isPlaceholder
                              ? palette.textTertiary
                              : palette.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Semantics(
                button: true,
                label: 'common.clear'.tr(),
                child: InkWell(
                  onTap: onBackspace,
                  onLongPress: onClear,
                  borderRadius: AppRadius.brStadium,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: AppSpacing.minTouchTarget,
                      minHeight: AppSpacing.minTouchTarget,
                    ),
                    child: Icon(
                      Icons.backspace_outlined,
                      size: AppSpacing.iconMd,
                      color: isPlaceholder
                          ? palette.textTertiary
                          : palette.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (errorText != null)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.s4),
              child: Text(
                errorText!,
                style: textTheme.labelSmall?.copyWith(
                  color: palette.expenseText,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
