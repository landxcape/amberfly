part of 'editor_sections.dart';

class EditorPickerTile extends StatelessWidget {
  const EditorPickerTile({
    super.key,
    required this.caption,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.hasValue,
    required this.onTap,
  });

  final String caption;
  final String label;
  final IconData icon;
  final Color iconColor;
  final bool hasValue;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: '$caption: $label',
      child: GrainSurface(
        color: palette.surface,
        borderRadius: AppRadius.br12,
        borderSide: BorderSide(
          color: palette.border.withValues(alpha: 0.45),
          width: AppSpacing.hairlineBorder,
        ),
        grainStrength: 0.028,
        child: Material(
          color: AppColors.transparent,
          child: InkWell(
            onTap: onTap,
            customBorder: const RoundedSuperellipseBorder(
              borderRadius: AppRadius.br12,
            ),
            child: Container(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.s56,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s12,
                vertical: AppSpacing.s8,
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: AppSpacing.iconMd,
                    color: iconColor,
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: palette.textTertiary,
                          ),
                        ),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelLarge?.copyWith(
                            color: hasValue
                                ? palette.textPrimary
                                : palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EditorDateTimeStrip extends StatelessWidget {
  const EditorDateTimeStrip({
    super.key,
    required this.date,
    required this.onPickDate,
    required this.onPickTime,
  });

  final DateTime date;
  final VoidCallback onPickDate;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dateLabel = DateFormat('MMM d, yyyy').format(date);
    final timeLabel = DateFormat('h:mm a').format(date);

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br12,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      grainStrength: 0.028,
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              label: '${'transactions.date_label'.tr()}: $dateLabel',
              child: InkWell(
                onTap: onPickDate,
                customBorder: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTouchTarget,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: AppSpacing.iconSm,
                        color: palette.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      Flexible(
                        child: Text(
                          dateLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextTheme.tabular(
                            (textTheme.labelLarge ?? const TextStyle()).copyWith(
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: AppSpacing.hairlineBorder,
            height: AppSpacing.s24,
            color: palette.border.withValues(alpha: 0.45),
          ),
          Expanded(
            child: Semantics(
              button: true,
              label: timeLabel,
              child: InkWell(
                onTap: onPickTime,
                customBorder: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTouchTarget,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: AppSpacing.iconSm,
                        color: palette.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      Flexible(
                        child: Text(
                          timeLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextTheme.tabular(
                            (textTheme.labelLarge ?? const TextStyle()).copyWith(
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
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

class EditorPickersSection extends StatelessWidget {
  const EditorPickersSection({
    super.key,
    required this.isTransfer,
    required this.isDeposit,
    this.isReconciliation = false,
    required this.sourceAccount,
    required this.destAccount,
    required this.selectedCategory,
    required this.showBudgetPicker,
    required this.budgetLabel,
    required this.hasBudgetId,
    required this.onPickSourceAccount,
    required this.onPickDestAccount,
    required this.onPickCategory,
    required this.onPickBudget,
    this.showBudgetRuleHint = false,
  });

  final bool isTransfer;
  final bool isDeposit;
  final bool isReconciliation;
  final EditorAccountOption? sourceAccount;
  final EditorAccountOption? destAccount;
  final EditorCategoryOption? selectedCategory;
  final bool showBudgetPicker;
  final String budgetLabel;
  final bool hasBudgetId;
  final VoidCallback? onPickSourceAccount;
  final VoidCallback? onPickDestAccount;
  final VoidCallback onPickCategory;
  final VoidCallback onPickBudget;
  final bool showBudgetRuleHint;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final primaryAccount = isDeposit ? destAccount : sourceAccount;
    final catResolved = selectedCategory != null
        ? CategoryIconMap.resolve(
            selectedCategory!.name,
            palette,
            iconKey: selectedCategory!.iconKey,
          )
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (isTransfer) ...[
              Expanded(
                child: EditorPickerTile(
                  caption: 'transactions.from_picker_btn'.tr(),
                  label: sourceAccount?.name ?? 'transactions.select_account'.tr(),
                  icon: sourceAccount != null
                      ? CategoryIconMap.accountIcon(sourceAccount!.type)
                      : Icons.account_balance_outlined,
                  iconColor: sourceAccount != null
                      ? palette.transferText
                      : palette.textTertiary,
                  hasValue: sourceAccount != null,
                  onTap: onPickSourceAccount,
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: EditorPickerTile(
                  caption: 'transactions.to_picker_btn'.tr(),
                  label: destAccount?.name ?? 'transactions.select_account'.tr(),
                  icon: destAccount != null
                      ? CategoryIconMap.accountIcon(destAccount!.type)
                      : Icons.account_balance_outlined,
                  iconColor: destAccount != null
                      ? palette.transferText
                      : palette.textTertiary,
                  hasValue: destAccount != null,
                  onTap: onPickDestAccount,
                ),
              ),
            ] else if (isReconciliation) ...[
              Expanded(
                child: EditorPickerTile(
                  caption: 'transactions.account_picker_btn'.tr(),
                  label:
                      primaryAccount?.name ?? 'transactions.select_account'.tr(),
                  icon: primaryAccount != null
                      ? CategoryIconMap.accountIcon(primaryAccount.type)
                      : Icons.account_balance_outlined,
                  iconColor: primaryAccount != null
                      ? palette.accentText
                      : palette.textTertiary,
                  hasValue: primaryAccount != null,
                  onTap: onPickSourceAccount,
                ),
              ),
            ] else ...[
              Expanded(
                child: EditorPickerTile(
                  caption: 'transactions.account_picker_btn'.tr(),
                  label:
                      primaryAccount?.name ?? 'transactions.select_account'.tr(),
                  icon: primaryAccount != null
                      ? CategoryIconMap.accountIcon(primaryAccount.type)
                      : Icons.account_balance_outlined,
                  iconColor: primaryAccount != null
                      ? palette.accentText
                      : palette.textTertiary,
                  hasValue: primaryAccount != null,
                  onTap: isDeposit ? onPickDestAccount : onPickSourceAccount,
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: EditorPickerTile(
                  caption: 'transactions.category_picker_btn'.tr(),
                  label: selectedCategory?.name ??
                      'transactions.select_category'.tr(),
                  icon: catResolved?.icon ?? Icons.category_outlined,
                  iconColor: catResolved?.color ?? palette.textTertiary,
                  hasValue: selectedCategory != null,
                  onTap: onPickCategory,
                ),
              ),
            ],
          ],
        ),
        if (showBudgetPicker) ...[
          const SizedBox(height: AppSpacing.s8),
          EditorPickerTile(
            caption: 'transactions.budget_picker_btn'.tr(),
            label: budgetLabel,
            icon: Icons.pie_chart_outline_rounded,
            iconColor: hasBudgetId ? palette.accentText : palette.textTertiary,
            hasValue: hasBudgetId,
            onTap: onPickBudget,
          ),
          if (showBudgetRuleHint) ...[
            const SizedBox(height: AppSpacing.s4),
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.s4),
              child: Text(
                'transactions.rule_budget_hint'.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: palette.textTertiary,
                    ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

class EditorKeypadFooter extends StatelessWidget {
  const EditorKeypadFooter({
    super.key,
    required this.keypadHeight,
    required this.enabled,
    required this.date,
    required this.onDigit,
    required this.onOperator,
    required this.onDecimal,
    required this.onEquals,
    required this.onPickDate,
    required this.onPickTime,
  });

  final double keypadHeight;
  final bool enabled;
  final DateTime date;
  final ValueChanged<String> onDigit;
  final ValueChanged<String> onOperator;
  final VoidCallback onDecimal;
  final VoidCallback onEquals;
  final VoidCallback onPickDate;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpacing.s8),
        SizedBox(
          height: keypadHeight,
          child: CalculatorKeypad(
            enabled: enabled,
            onDigit: onDigit,
            onOperator: onOperator,
            onDecimal: onDecimal,
            onEquals: onEquals,
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        EditorDateTimeStrip(
          date: date,
          onPickDate: onPickDate,
          onPickTime: onPickTime,
        ),
      ],
    );
  }
}
