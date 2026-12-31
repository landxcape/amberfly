part of 'editor_sections.dart';

class EditorSplitLinesSection extends StatelessWidget {
  const EditorSplitLinesSection({
    super.key,
    required this.splitLines,
    required this.categories,
    required this.budgets,
    required this.currencySymbol,
    required this.enabled,
    this.amountEnabled = true,
    required this.onAmountChanged,
    required this.onNotesChanged,
    required this.onPickCategory,
    required this.onPickBudget,
    required this.onRemove,
  });

  final List<EditorSplitLine> splitLines;
  final List<EditorCategoryOption> categories;
  final List<EditorBudgetOption> budgets;
  final String currencySymbol;
  final bool enabled;
  final bool amountEnabled;
  final void Function(String splitId, String value) onAmountChanged;
  final void Function(String splitId, String value) onNotesChanged;
  final ValueChanged<EditorSplitLine> onPickCategory;
  final ValueChanged<EditorSplitLine> onPickBudget;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < splitLines.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.s6),
          _SplitLineCard(
            key: ValueKey<String>(splitLines[i].id),
            index: i + 2,
            line: splitLines[i],
            categoryName: categories
                    .where((c) => c.id == splitLines[i].categoryId)
                    .firstOrNull
                    ?.name ??
                splitLines[i].categoryName,
            budgetName: budgets
                    .where((b) => b.id == splitLines[i].budgetId)
                    .firstOrNull
                    ?.name ??
                splitLines[i].budgetName,
            showBudgetPicker: budgets.isNotEmpty || splitLines[i].hasBudgetId,
            currencySymbol: currencySymbol,
            enabled: enabled,
            amountEnabled: amountEnabled,
            onAmountChanged: (v) => onAmountChanged(splitLines[i].id, v),
            onNotesChanged: (v) => onNotesChanged(splitLines[i].id, v),
            onPickCategory: () => onPickCategory(splitLines[i]),
            onPickBudget: () => onPickBudget(splitLines[i]),
            onRemove: () => onRemove(splitLines[i].id),
          ),
        ],
      ],
    );
  }
}

class _SplitLineCard extends StatefulWidget {
  const _SplitLineCard({
    super.key,
    required this.index,
    required this.line,
    required this.categoryName,
    required this.budgetName,
    required this.showBudgetPicker,
    required this.currencySymbol,
    required this.enabled,
    required this.amountEnabled,
    required this.onAmountChanged,
    required this.onNotesChanged,
    required this.onPickCategory,
    required this.onPickBudget,
    required this.onRemove,
  });

  final int index;
  final EditorSplitLine line;
  final String? categoryName;
  final String? budgetName;
  final bool showBudgetPicker;
  final String currencySymbol;
  final bool enabled;
  final bool amountEnabled;
  final ValueChanged<String> onAmountChanged;
  final ValueChanged<String> onNotesChanged;
  final VoidCallback onPickCategory;
  final VoidCallback onPickBudget;
  final VoidCallback onRemove;

  @override
  State<_SplitLineCard> createState() => _SplitLineCardState();
}

class _SplitLineCardState extends State<_SplitLineCard> {
  late final TextEditingController _amountController =
      TextEditingController(text: widget.line.amountExpression);
  late final TextEditingController _notesController =
      TextEditingController(text: widget.line.notes);

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return GrainSurface(
      padding: const EdgeInsets.all(AppSpacing.s8),
      color: palette.surface,
      borderRadius: AppRadius.br12,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      grainStrength: 0.026,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'transactions.split_line_title'.tr(
                    namedArgs: <String, String>{'index': '${widget.index}'},
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: palette.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(
                width: AppSpacing.minTouchTarget,
                height: AppSpacing.minTouchTarget,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  iconSize: AppSpacing.iconSm,
                  tooltip: 'transactions.remove_split'.tr(),
                  onPressed: widget.enabled ? widget.onRemove : null,
                  icon: Icon(
                    Icons.close_rounded,
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s6),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _amountController,
                  enabled: widget.enabled && widget.amountEnabled,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.next,
                  onChanged: widget.onAmountChanged,
                  style: textTheme.bodyMedium?.copyWith(
                    color: palette.textPrimary,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    prefixText: '${widget.currencySymbol} ',
                    hintText: 'transactions.amount_hint'.tr(),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s8,
                      vertical: AppSpacing.s8,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s6),
              Expanded(
                flex: 3,
                child: OutlinedButton.icon(
                  onPressed: widget.enabled ? widget.onPickCategory : null,
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: widget.categoryName != null
                        ? palette.accentContainer
                        : null,
                    foregroundColor: widget.categoryName != null
                        ? palette.accentText
                        : palette.textPrimary,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                    side: widget.categoryName != null
                        ? BorderSide.none
                        : BorderSide(
                            color: palette.border.withValues(alpha: 0.45),
                            width: AppSpacing.hairlineBorder,
                          ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s8,
                    ),
                  ),
                  icon: Icon(
                    Icons.category_outlined,
                    size: AppSpacing.iconXs,
                    color: widget.categoryName != null
                        ? palette.accentText
                        : palette.textTertiary,
                  ),
                  label: Text(
                    widget.categoryName ?? 'transactions.select_category'.tr(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: widget.categoryName != null
                          ? palette.accentText
                          : palette.textPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s6),
          Row(
            children: [
              if (widget.showBudgetPicker) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: widget.enabled ? widget.onPickBudget : null,
                    style: OutlinedButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: widget.budgetName != null
                          ? palette.accentContainer
                          : null,
                      foregroundColor: widget.budgetName != null
                          ? palette.accentText
                          : palette.textPrimary,
                      shape: const RoundedSuperellipseBorder(
                        borderRadius: AppRadius.br12,
                      ),
                      side: widget.budgetName != null
                          ? BorderSide.none
                          : BorderSide(
                              color: palette.border.withValues(alpha: 0.45),
                              width: AppSpacing.hairlineBorder,
                            ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s8,
                      ),
                    ),
                    icon: Icon(
                      Icons.pie_chart_outline_rounded,
                      size: AppSpacing.iconXs,
                      color: widget.budgetName != null
                          ? palette.accentText
                          : palette.textTertiary,
                    ),
                    label: Text(
                      widget.budgetName ?? 'transactions.select_budget'.tr(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelSmall?.copyWith(
                        color: widget.budgetName != null
                            ? palette.accentText
                            : palette.textPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s6),
              ],
              Expanded(
                child: TextField(
                  controller: _notesController,
                  enabled: widget.enabled,
                  maxLines: 1,
                  textInputAction: TextInputAction.done,
                  onChanged: widget.onNotesChanged,
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.textPrimary,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'transactions.notes_label'.tr(),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s8,
                      vertical: AppSpacing.s8,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
