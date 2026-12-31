import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/shared/widgets/buttons/primary_button.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shared bottom sheet for creating or editing a category.
/// Supports local-only icon selection and 12 mineral pastel color swatches.
class CreateCategorySheet extends StatefulWidget {
  const CreateCategorySheet({
    super.key,
    required this.onCreate,
    this.initialCategory,
    this.onUpdate,
  });

  final CategoryEntity? initialCategory;
  final void Function({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  }) onCreate;
  final void Function({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
    required bool syncRemote,
  })? onUpdate;

  @override
  State<CreateCategorySheet> createState() => _CreateCategorySheetState();
}

class _CreateCategorySheetState extends State<CreateCategorySheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _notesController;
  late final ValueNotifier<String?> _selectedColorHex;
  late final ValueNotifier<String?> _selectedIconKey;
  final ValueNotifier<String?> _nameError = ValueNotifier<String?>(null);
  final ValueNotifier<String?> _notesError = ValueNotifier<String?>(null);

  bool get _isEditing => widget.initialCategory != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialCategory;
    _nameController = TextEditingController(text: initial?.name ?? '');
    _notesController = TextEditingController(text: initial?.notes ?? '');
    _selectedColorHex = ValueNotifier<String?>(_normalizeHex(initial?.color));
    _selectedIconKey = ValueNotifier<String?>(
      initial?.iconKey?.trim().toLowerCase().isEmpty ?? true
          ? null
          : initial?.iconKey?.trim().toLowerCase(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    _selectedColorHex.dispose();
    _selectedIconKey.dispose();
    _nameError.dispose();
    _notesError.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    final name = _nameController.text.trim();
    final rawNotes = _notesController.text.trim();
    final notes = rawNotes.isEmpty ? null : rawNotes;

    String? nameError;
    if (name.isEmpty) {
      nameError = 'categories.name_required'.tr();
    } else if (name.length > FireflyTextUtils.maxCategoryNameLength) {
      nameError = 'categories.name_too_long'.tr();
    }
    final notesError = notes != null &&
            notes.length > FireflyTextUtils.maxCategoryNotesLength
        ? 'categories.notes_too_long'.tr()
        : null;
    if (nameError != null || notesError != null) {
      _nameError.value = nameError;
      _notesError.value = notesError;
      return;
    }

    final color = _selectedColorHex.value;
    final iconKey = _selectedIconKey.value;
    final initial = widget.initialCategory;

    if (initial != null && widget.onUpdate != null) {
      final initialNotes = initial.notes?.trim();
      final normalizedInitialNotes =
          (initialNotes == null || initialNotes.isEmpty) ? null : initialNotes;
      final syncRemote = name != initial.name.trim() ||
          color != _normalizeHex(initial.color) ||
          notes != normalizedInitialNotes;
      widget.onUpdate!(
        id: initial.id,
        name: name,
        color: color,
        notes: notes,
        iconKey: iconKey,
        syncRemote: syncRemote,
      );
    } else {
      widget.onCreate(
        name: name,
        color: color,
        notes: notes,
        iconKey: iconKey,
      );
    }
    Navigator.of(context).pop();
  }

  static String? _normalizeHex(String? raw) {
    final cleaned = raw?.trim().replaceAll('#', '').toUpperCase();
    if (cleaned == null || cleaned.isEmpty) return null;
    return cleaned;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final hairline = palette.border.withValues(alpha: 0.45);

    return FloatingGrainSheet(
      maxHeightFactor: 0.86,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s0,
        AppSpacing.s20,
        AppSpacing.s24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppSpacing.s16),
            Text(
              _isEditing
                  ? 'categories.edit_title'.tr()
                  : 'categories.create_title'.tr(),
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s20),
            Text(
              'categories.name_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            ValueListenableBuilder<String?>(
              valueListenable: _nameError,
              builder: (context, nameError, _) => TextField(
                controller: _nameController,
                autofocus: !_isEditing,
                textInputAction: TextInputAction.next,
                maxLength: FireflyTextUtils.maxCategoryNameLength,
                maxLengthEnforcement: MaxLengthEnforcement.none,
                buildCounter: (
                  context, {
                  required currentLength,
                  required isFocused,
                  maxLength,
                }) {
                  if (maxLength == null || currentLength < 80) return null;
                  final isOver = currentLength > maxLength;
                  return Text(
                    '$currentLength/$maxLength',
                    style: textTheme.labelSmall?.copyWith(
                      color:
                          isOver ? palette.expenseText : palette.textTertiary,
                    ),
                  );
                },
                onChanged: (_) {
                  if (_nameError.value != null) {
                    _nameError.value = null;
                  }
                },
                decoration: InputDecoration(
                  hintText: 'categories.name_hint'.tr(),
                  errorText: nameError,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            Text(
              'categories.icon_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            ValueListenableBuilder<String?>(
              valueListenable: _selectedIconKey,
              builder: (context, selectedIconKey, _) => Wrap(
                spacing: AppSpacing.s8,
                runSpacing: AppSpacing.s8,
                children: [
                  _IconAutoChip(
                    label: 'categories.icon_auto'.tr(),
                    selected: selectedIconKey == null,
                    accentContainerColor: palette.accentContainer,
                    accentTextColor: palette.accentText,
                    surfaceColor: palette.surface,
                    hairlineColor: hairline,
                    textColor: selectedIconKey == null
                        ? palette.accentText
                        : palette.textSecondary,
                    onTap: () => _selectedIconKey.value = null,
                  ),
                  for (final entry in CategoryIconMap.selectableIcons)
                    _IconOptionTile(
                      icon: entry.icon,
                      semanticLabel: entry.key.replaceAll('_', ' '),
                      selected: selectedIconKey == entry.key,
                      accentContainerColor: palette.accentContainer,
                      accentTextColor: palette.accentText,
                      surfaceColor: palette.surface,
                      hairlineColor: hairline,
                      unselectedIconColor: palette.textSecondary,
                      onTap: () {
                        _selectedIconKey.value =
                            selectedIconKey == entry.key ? null : entry.key;
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            Text(
              'categories.color_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            ValueListenableBuilder<String?>(
              valueListenable: _selectedColorHex,
              builder: (context, selectedColorHex, _) => Wrap(
                spacing: AppSpacing.s4,
                runSpacing: AppSpacing.s4,
                children: [
                  for (final hex in CategoryIconMap.pastelCategoryHexes)
                    Semantics(
                      button: true,
                      selected: selectedColorHex == hex,
                      label: hex,
                      child: InkWell(
                        onTap: () {
                          _selectedColorHex.value =
                              _selectedColorHex.value == hex ? null : hex;
                        },
                        customBorder: const RoundedSuperellipseBorder(
                          borderRadius: AppRadius.br12,
                        ),
                        child: SizedBox(
                          width: AppSpacing.minTouchTarget,
                          height: AppSpacing.minTouchTarget,
                          child: Center(
                            child: Container(
                              width: AppSpacing.s32,
                              height: AppSpacing.s32,
                              decoration: ShapeDecoration(
                                color: Color(int.parse('FF$hex', radix: 16)),
                                shape: RoundedSuperellipseBorder(
                                  borderRadius: AppRadius.br12,
                                  side: selectedColorHex == hex
                                      ? BorderSide(
                                          color: palette.textPrimary,
                                          width: AppSpacing.s2,
                                        )
                                      : BorderSide(
                                          color: hairline,
                                          width: AppSpacing.hairlineBorder,
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            Text(
              'categories.notes_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            ValueListenableBuilder<String?>(
              valueListenable: _notesError,
              builder: (context, notesError, _) => TextField(
                controller: _notesController,
                maxLines: 2,
                maxLength: FireflyTextUtils.maxCategoryNotesLength,
                maxLengthEnforcement: MaxLengthEnforcement.none,
                buildCounter: (
                  context, {
                  required currentLength,
                  required isFocused,
                  maxLength,
                }) {
                  if (maxLength == null || currentLength < 60000) return null;
                  final isOver = currentLength > maxLength;
                  return Text(
                    '$currentLength/$maxLength',
                    style: textTheme.labelSmall?.copyWith(
                      color:
                          isOver ? palette.expenseText : palette.textTertiary,
                    ),
                  );
                },
                onChanged: (_) {
                  if (_notesError.value != null) {
                    _notesError.value = null;
                  }
                },
                decoration: InputDecoration(
                  hintText: 'categories.notes_hint'.tr(),
                  errorText: notesError,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.s24),
            PrimaryButton(
              label: _isEditing
                  ? 'categories.save_changes'.tr()
                  : 'common.create'.tr(),
              onPressed: _validateAndSubmit,
            ),
          ],
        ),
      ),
    );
  }
}

class _IconAutoChip extends StatelessWidget {
  const _IconAutoChip({
    required this.label,
    required this.selected,
    required this.accentContainerColor,
    required this.accentTextColor,
    required this.surfaceColor,
    required this.hairlineColor,
    required this.textColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color accentContainerColor;
  final Color accentTextColor;
  final Color surfaceColor;
  final Color hairlineColor;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        customBorder: const RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
        ),
        child: Container(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTouchTarget,
            minHeight: AppSpacing.minTouchTarget,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: selected ? accentContainerColor : surfaceColor,
            shape: RoundedSuperellipseBorder(
              borderRadius: AppRadius.br12,
              side: BorderSide(
                color: selected
                    ? accentTextColor.withValues(alpha: 0.45)
                    : hairlineColor,
                width: AppSpacing.hairlineBorder,
              ),
            ),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}

class _IconOptionTile extends StatelessWidget {
  const _IconOptionTile({
    required this.icon,
    required this.semanticLabel,
    required this.selected,
    required this.accentContainerColor,
    required this.accentTextColor,
    required this.surfaceColor,
    required this.hairlineColor,
    required this.unselectedIconColor,
    required this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final bool selected;
  final Color accentContainerColor;
  final Color accentTextColor;
  final Color surfaceColor;
  final Color hairlineColor;
  final Color unselectedIconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: semanticLabel,
      child: InkWell(
        onTap: onTap,
        customBorder: const RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
        ),
        child: Container(
          width: AppSpacing.minTouchTarget,
          height: AppSpacing.minTouchTarget,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: selected ? accentContainerColor : surfaceColor,
            shape: RoundedSuperellipseBorder(
              borderRadius: AppRadius.br12,
              side: BorderSide(
                color: selected
                    ? accentTextColor.withValues(alpha: 0.45)
                    : hairlineColor,
                width: AppSpacing.hairlineBorder,
              ),
            ),
          ),
          child: Icon(
            icon,
            size: AppSpacing.iconSm,
            color: selected ? accentTextColor : unselectedIconColor,
          ),
        ),
      ),
    );
  }
}
