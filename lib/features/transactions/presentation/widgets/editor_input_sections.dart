part of 'editor_sections.dart';

class EditorReadOnlySplitBanner extends StatelessWidget {
  const EditorReadOnlySplitBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s8),
      decoration: ShapeDecoration(
        color: palette.pendingBg,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
          side: BorderSide(
            color: palette.pending.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.call_split_rounded,
            size: AppSpacing.iconSm,
            color: palette.pendingText,
          ),
          const SizedBox(width: AppSpacing.s8),
          Expanded(
            child: Text(
              'transactions.multi_split_readonly'.tr(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: palette.textPrimary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class EditorReconciledLockedBanner extends StatelessWidget {
  const EditorReconciledLockedBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s8),
      decoration: ShapeDecoration(
        color: palette.incomeBg,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
          side: BorderSide(
            color: palette.incomeText.withValues(alpha: 0.35),
            width: AppSpacing.hairlineBorder,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lock_outline_rounded,
            size: AppSpacing.iconSm,
            color: palette.incomeText,
          ),
          const SizedBox(width: AppSpacing.s8),
          Expanded(
            child: Text(
              'transactions.reconciled_locked_hint'.tr(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: palette.textPrimary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class EditorDescriptionField extends StatelessWidget {
  const EditorDescriptionField({
    super.key,
    required this.controller,
    required this.enabled,
    required this.onChanged,
    this.hintText,
  });

  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final isTooLong =
            value.text.length > FireflyTextUtils.maxDescriptionLength;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              label: 'transactions.description_label'.tr(),
              textField: true,
              child: GrainSurface(
                color: palette.surface,
                borderRadius: AppRadius.br12,
                borderSide: BorderSide(
                  color: isTooLong
                      ? palette.expenseText
                      : palette.border.withValues(alpha: 0.45),
                  width: AppSpacing.hairlineBorder,
                ),
                grainStrength: 0.024,
                child: TextField(
                  controller: controller,
                  enabled: enabled,
                  maxLines: 1,
                  maxLength: FireflyTextUtils.maxDescriptionLength,
                  maxLengthEnforcement: MaxLengthEnforcement.none,
                  buildCounter: (
                    context, {
                    required currentLength,
                    required isFocused,
                    maxLength,
                  }) {
                    if (maxLength == null || currentLength < 800) return null;
                    final isOver = currentLength > maxLength;
                    return Padding(
                      padding: const EdgeInsets.only(
                        right: AppSpacing.s12,
                        bottom: AppSpacing.s4,
                      ),
                      child: Text(
                        '$currentLength/$maxLength',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: isOver
                                  ? palette.expenseText
                                  : palette.textTertiary,
                            ),
                      ),
                    );
                  },
                  textInputAction: TextInputAction.next,
                  onChanged: onChanged,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: palette.textPrimary),
                  decoration: InputDecoration(
                    isDense: true,
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s12,
                      vertical: AppSpacing.s12,
                    ),
                    hintText: hintText ?? 'transactions.description_hint'.tr(),
                  ),
                ),
              ),
            ),
            if (isTooLong)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s12,
                  AppSpacing.s4,
                  AppSpacing.s12,
                  0,
                ),
                child: Text(
                  'transactions.description_too_long'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: palette.expenseText),
                ),
              ),
          ],
        );
      },
    );
  }
}

class EditorNotesField extends StatelessWidget {
  const EditorNotesField({
    super.key,
    required this.controller,
    required this.enabled,
    required this.onChanged,
    this.expands = false,
  });

  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final bool expands;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Semantics(
      label: 'transactions.add_notes_label'.tr(),
      textField: true,
      child: GrainSurface(
        color: palette.surface,
        borderRadius: AppRadius.br12,
        borderSide: BorderSide(
          color: palette.border.withValues(alpha: 0.45),
          width: AppSpacing.hairlineBorder,
        ),
        grainStrength: 0.024,
        child: TextField(
          controller: controller,
          enabled: enabled,
          expands: expands,
          minLines: expands ? null : 2,
          maxLines: expands ? null : 6,
          textAlignVertical:
              expands ? TextAlignVertical.top : TextAlignVertical.center,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          onChanged: onChanged,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(color: palette.textPrimary),
          decoration: InputDecoration(
            isDense: true,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s12,
            ),
            hintText: 'transactions.add_notes_hint'.tr(),
          ),
        ),
      ),
    );
  }
}

Future<bool> showEditorDeleteDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text('transactions.delete_title'.tr()),
      content: Text('transactions.delete_message'.tr()),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text('common.cancel'.tr()),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text('common.delete'.tr()),
        ),
      ],
    ),
  );
  return confirmed == true;
}

Future<String?> showEditorAddTagDialog(
  BuildContext context, {
  List<String> suggestedTags = const <String>[],
  String? title,
  String? confirmLabel,
}) async {
  final result = await showDialog<String>(
    context: context,
    builder: (_) => _AddTagDialog(
      suggestedTags: suggestedTags,
      title: title,
      confirmLabel: confirmLabel,
    ),
  );
  if (result == null || result.isEmpty) return null;
  return result;
}

class _AddTagDialog extends StatefulWidget {
  const _AddTagDialog({
    required this.suggestedTags,
    this.title,
    this.confirmLabel,
  });

  final List<String> suggestedTags;
  final String? title;
  final String? confirmLabel;

  @override
  State<_AddTagDialog> createState() => _AddTagDialogState();
}

class _AddTagDialogState extends State<_AddTagDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text(widget.title ?? 'transactions.add_tag'.tr()),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                hintText: 'transactions.tag_hint'.tr(),
              ),
              onSubmitted: (value) => Navigator.of(context).pop(value.trim()),
            ),
            if (widget.suggestedTags.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s12),
              Text(
                'transactions.suggested_tags'.tr(),
                style:
                    textTheme.labelSmall?.copyWith(color: palette.textSecondary),
              ),
              const SizedBox(height: AppSpacing.s8),
              Wrap(
                spacing: AppSpacing.s6,
                runSpacing: AppSpacing.s6,
                children: [
                  for (final tag in widget.suggestedTags)
                    ActionChip(
                      label: Text(tag, style: textTheme.labelSmall),
                      shape: const StadiumBorder(),
                      side: BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                      backgroundColor: palette.surface,
                      visualDensity: VisualDensity.compact,
                      onPressed: () => Navigator.of(context).pop(tag),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('common.cancel'.tr()),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: Text(widget.confirmLabel ?? 'common.add'.tr()),
        ),
      ],
    );
  }
}
