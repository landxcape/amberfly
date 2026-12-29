part of 'editor_sections.dart';

class EditorMetadataStrip extends StatelessWidget {
  const EditorMetadataStrip({
    super.key,
    required this.reconciled,
    this.isReconciliation = false,
    required this.tags,
    required this.enabled,
    required this.showBudgetRuleHint,
    this.showAddSplit = false,
    this.showDescriptionToggle = false,
    this.descriptionExpanded = false,
    this.onToggleDescription,
    required this.onReconciledChanged,
    this.onReconciliationChanged,
    this.onAddSplit,
    required this.onAddTag,
    required this.onRemoveTag,
    this.piggyBankLabel,
    this.hasPiggyBank = false,
    this.onPickPiggyBank,
    this.attachmentCount = 0,
    this.onAttach,
  });

  final bool reconciled;
  final bool isReconciliation;
  final List<String> tags;
  final bool enabled;
  final bool showBudgetRuleHint;
  final bool showAddSplit;
  final bool showDescriptionToggle;
  final bool descriptionExpanded;
  final VoidCallback? onToggleDescription;
  final ValueChanged<bool> onReconciledChanged;
  final ValueChanged<bool>? onReconciliationChanged;
  final VoidCallback? onAddSplit;
  final VoidCallback onAddTag;
  final ValueChanged<String> onRemoveTag;
  final String? piggyBankLabel;
  final bool hasPiggyBank;
  final VoidCallback? onPickPiggyBank;
  final int attachmentCount;
  final VoidCallback? onAttach;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 92),
      child: SingleChildScrollView(
        child: Wrap(
          spacing: AppSpacing.s6,
          runSpacing: AppSpacing.s6,
          children: [
            if (showDescriptionToggle && onToggleDescription != null)
              FilterChip(
                selected: descriptionExpanded,
                onSelected: enabled ? (_) => onToggleDescription!() : null,
                avatar: Icon(
                  Icons.short_text_rounded,
                  size: AppSpacing.iconXs,
                  color: descriptionExpanded
                      ? palette.accentText
                      : palette.textSecondary,
                ),
                label: Text(
                  'transactions.description_label'.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: descriptionExpanded
                        ? palette.accentText
                        : palette.textSecondary,
                  ),
                ),
                showCheckmark: false,
                shape: const StadiumBorder(),
                side: BorderSide.none,
                selectedColor: palette.accentContainer,
                backgroundColor: palette.surface,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            if (showAddSplit && onAddSplit != null)
              ActionChip(
                avatar: Icon(
                  Icons.call_split_rounded,
                  size: AppSpacing.iconXs,
                  color: palette.accentText,
                ),
                label: Text(
                  'transactions.add_split'.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: palette.accentText,
                  ),
                ),
                shape: const StadiumBorder(),
                side: BorderSide.none,
                backgroundColor: palette.accentContainer,
                onPressed: enabled ? onAddSplit : null,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            if (onReconciliationChanged != null)
              FilterChip(
                selected: isReconciliation,
                onSelected: enabled ? onReconciliationChanged : null,
                checkmarkColor: palette.accentText,
                avatar: Icon(
                  Icons.balance_rounded,
                  size: AppSpacing.iconXs,
                  color: isReconciliation
                      ? palette.accentText
                      : palette.textSecondary,
                ),
                label: Text(
                  'transactions.reconciliation_label'.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: isReconciliation
                        ? palette.accentText
                        : palette.textPrimary,
                  ),
                ),
                shape: const StadiumBorder(),
                side: isReconciliation
                    ? BorderSide.none
                    : BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                selectedColor: palette.accentContainer,
                backgroundColor: palette.surface,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            FilterChip(
              selected: reconciled,
              onSelected: enabled ? onReconciledChanged : null,
              checkmarkColor: palette.incomeText,
              avatar: Icon(
                reconciled
                    ? Icons.verified_rounded
                    : Icons.verified_outlined,
                size: AppSpacing.iconXs,
                color:
                    reconciled ? palette.incomeText : palette.textSecondary,
              ),
              label: Text(
                'transactions.reconciled_label'.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color:
                      reconciled ? palette.incomeText : palette.textPrimary,
                ),
              ),
              shape: const StadiumBorder(),
              side: reconciled
                  ? BorderSide.none
                  : BorderSide(
                      color: palette.border.withValues(alpha: 0.45),
                      width: AppSpacing.hairlineBorder,
                    ),
              selectedColor: palette.incomeBg,
              backgroundColor: palette.surface,
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            for (final tag in tags)
              InputChip(
                label: Text(
                  tag,
                  style: textTheme.labelSmall?.copyWith(
                    color: palette.accentText,
                  ),
                ),
                avatar: Icon(
                  Icons.label_outline_rounded,
                  size: AppSpacing.iconXs,
                  color: palette.accentText,
                ),
                deleteIconColor: palette.accentText,
                shape: const StadiumBorder(),
                side: BorderSide.none,
                backgroundColor: palette.accentContainer,
                onDeleted: enabled ? () => onRemoveTag(tag) : null,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ActionChip(
              avatar: Icon(
                Icons.add_rounded,
                size: AppSpacing.iconXs,
                color: palette.accentText,
              ),
              label: Text(
                'transactions.add_tag'.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: palette.accentText,
                ),
              ),
              shape: const StadiumBorder(),
              side: BorderSide.none,
              backgroundColor: palette.accentContainer,
              onPressed: enabled ? onAddTag : null,
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            if (onPickPiggyBank != null)
              FilterChip(
                selected: hasPiggyBank,
                onSelected: enabled ? (_) => onPickPiggyBank!() : null,
                showCheckmark: false,
                avatar: Icon(
                  Icons.savings_outlined,
                  size: AppSpacing.iconXs,
                  color:
                      hasPiggyBank ? palette.accentText : palette.textSecondary,
                ),
                label: Text(
                  piggyBankLabel ?? 'accounts.piggy_banks_title'.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: hasPiggyBank
                        ? palette.accentText
                        : palette.textPrimary,
                  ),
                ),
                shape: const StadiumBorder(),
                side: hasPiggyBank
                    ? BorderSide.none
                    : BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                selectedColor: palette.accentContainer,
                backgroundColor: palette.surface,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            if (onAttach != null)
              ActionChip(
                avatar: Icon(
                  Icons.attach_file_rounded,
                  size: AppSpacing.iconXs,
                  color: attachmentCount > 0
                      ? palette.accentText
                      : palette.textSecondary,
                ),
                label: Text(
                  attachmentCount > 0
                      ? 'transactions.attach_action_count'.tr(
                          namedArgs: <String, String>{
                            'count': '$attachmentCount',
                          },
                        )
                      : 'transactions.attach_action'.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: attachmentCount > 0
                        ? palette.accentText
                        : palette.textPrimary,
                  ),
                ),
                shape: const StadiumBorder(),
                side: attachmentCount > 0
                    ? BorderSide.none
                    : BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                backgroundColor: attachmentCount > 0
                    ? palette.accentContainer
                    : palette.surface,
                onPressed: enabled ? onAttach : null,
                visualDensity: VisualDensity.compact,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
          ],
        ),
      ),
    );
  }
}
