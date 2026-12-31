import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Editable list of `key -> value` pairs (used for type mappings and aliases).
class CsvMapEntryList extends StatelessWidget {
  const CsvMapEntryList({
    super.key,
    required this.title,
    required this.entries,
    required this.keyHint,
    required this.valueHint,
    required this.onChanged,
    this.valueOptions,
  });

  final String title;
  final Map<String, String> entries;
  final String keyHint;
  final String valueHint;
  final ValueChanged<Map<String, String>> onChanged;
  final List<String>? valueOptions;

  Future<void> _editEntry(
    BuildContext context, {
    String? existingKey,
    String? existingValue,
  }) async {
    final result = await showDialog<MapEntry<String, String>>(
      context: context,
      builder: (dialogContext) => _MapEntryDialog(
        title: title,
        initialKey: existingKey ?? '',
        initialValue: existingValue ?? (valueOptions?.first ?? ''),
        keyHint: keyHint,
        valueHint: valueHint,
        valueOptions: valueOptions,
      ),
    );
    if (result == null) return;
    final next = Map<String, String>.from(entries);
    if (existingKey != null && existingKey != result.key) {
      next.remove(existingKey);
    }
    next[result.key] = result.value;
    onChanged(next);
  }

  void _remove(String key) {
    final next = Map<String, String>.from(entries)..remove(key);
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '$title (${entries.length})',
                style: textTheme.labelMedium,
              ),
            ),
            TextButton.icon(
              onPressed: () => _editEntry(context),
              icon: const Icon(Icons.add_rounded, size: AppSpacing.iconSm),
              label: Text('backup.import_config_add'.tr()),
            ),
          ],
        ),
        if (entries.isNotEmpty)
          Wrap(
            spacing: AppSpacing.s6,
            runSpacing: AppSpacing.s6,
            children: [
              for (final entry in entries.entries)
                InputChip(
                  label: Text(
                    '${entry.key} -> ${entry.value}',
                    style: textTheme.bodySmall,
                  ),
                  backgroundColor: palette.surface,
                  onPressed: () => _editEntry(
                    context,
                    existingKey: entry.key,
                    existingValue: entry.value,
                  ),
                  onDeleted: () => _remove(entry.key),
                ),
            ],
          ),
      ],
    );
  }
}

class _MapEntryDialog extends StatefulWidget {
  const _MapEntryDialog({
    required this.title,
    required this.initialKey,
    required this.initialValue,
    required this.keyHint,
    required this.valueHint,
    this.valueOptions,
  });

  final String title;
  final String initialKey;
  final String initialValue;
  final String keyHint;
  final String valueHint;
  final List<String>? valueOptions;

  @override
  State<_MapEntryDialog> createState() => _MapEntryDialogState();
}

class _MapEntryDialogState extends State<_MapEntryDialog> {
  late final TextEditingController _keyController;
  late final TextEditingController _valueController;
  late String _selectedOption;

  @override
  void initState() {
    super.initState();
    _keyController = TextEditingController(text: widget.initialKey);
    _valueController = TextEditingController(text: widget.initialValue);
    final options = widget.valueOptions;
    if (options != null && options.isNotEmpty) {
      _selectedOption = options.contains(widget.initialValue)
          ? widget.initialValue
          : options.first;
    } else {
      _selectedOption = '';
    }
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  void _submit() {
    final key = _keyController.text.trim();
    final value = widget.valueOptions != null
        ? _selectedOption
        : _valueController.text.trim();
    if (key.isEmpty || value.isEmpty) return;
    Navigator.of(context).pop(MapEntry<String, String>(key, value));
  }

  @override
  Widget build(BuildContext context) {
    final options = widget.valueOptions;
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _keyController,
              decoration: InputDecoration(
                labelText: widget.keyHint,
                border: const OutlineInputBorder(borderRadius: AppRadius.br12),
              ),
              autofocus: true,
            ),
            const SizedBox(height: AppSpacing.s12),
            if (options != null && options.isNotEmpty)
              DropdownButtonFormField<String>(
                initialValue: _selectedOption,
                decoration: InputDecoration(
                  labelText: widget.valueHint,
                  border: const OutlineInputBorder(borderRadius: AppRadius.br12),
                ),
                items: [
                  for (final opt in options)
                    DropdownMenuItem<String>(value: opt, child: Text(opt)),
                ],
                onChanged: (next) {
                  if (next != null) setState(() => _selectedOption = next);
                },
              )
            else
              TextField(
                controller: _valueController,
                decoration: InputDecoration(
                  labelText: widget.valueHint,
                  border: const OutlineInputBorder(borderRadius: AppRadius.br12),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('common.cancel'.tr()),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text('common.save'.tr()),
        ),
      ],
    );
  }
}

String formatCsvRuleSummary(CsvImportRule rule) {
  final when = rule.when;
  final then = rule.then;
  final conds = <String>[
    if (when.date != null) 'date=${when.date}',
    if (when.type != null) 'type=${when.type}',
    if (when.category != null) 'cat=${when.category}',
    if (when.categoryIn.isNotEmpty) 'cat in [${when.categoryIn.join(', ')}]',
    if (when.amount != null) 'amt=${when.amount}',
    if (when.amountIn.isNotEmpty) 'amt in [${when.amountIn.join(', ')}]',
    if (when.notesEquals != null) 'notes="${when.notesEquals}"',
    if (when.notesContainsAny.isNotEmpty)
      'notes~[${when.notesContainsAny.join(', ')}]',
  ];
  final acts = <String>[
    if (then.setType != null && then.setType!.isNotEmpty) 'type=${then.setType}',
    if (then.setCategory != null)
      'cat=${then.setCategory!.isEmpty ? '""' : then.setCategory}',
    if (then.setSourceName != null) 'src=${then.setSourceName}',
    if (then.setDestinationName != null) 'dst=${then.setDestinationName}',
    if (then.addTags.isNotEmpty) '+tags:[${then.addTags.join(', ')}]',
  ];
  final left = conds.isEmpty ? 'any row' : conds.join(' & ');
  final right = acts.isEmpty ? 'no change' : acts.join(', ');
  return '$left -> $right';
}

/// Modal bottom sheet for editing all `when` and `then` fields of a single rule.
class CsvRuleEditorSheet extends StatefulWidget {
  const CsvRuleEditorSheet({super.key, this.initialRule});

  final CsvImportRule? initialRule;

  @override
  State<CsvRuleEditorSheet> createState() => _CsvRuleEditorSheetState();
}

class _CsvRuleEditorSheetState extends State<CsvRuleEditorSheet> {
  late final TextEditingController _dateCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _categoryInCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _amountInCtrl;
  late final TextEditingController _notesEqCtrl;
  late final TextEditingController _notesAnyCtrl;
  late final TextEditingController _setCategoryCtrl;
  late final TextEditingController _setSourceCtrl;
  late final TextEditingController _setDestCtrl;
  late final TextEditingController _addTagsCtrl;

  String? _whenType;
  String? _setType;
  bool _clearCategory = false;

  @override
  void initState() {
    super.initState();
    final when = widget.initialRule?.when;
    final then = widget.initialRule?.then;
    _dateCtrl = TextEditingController(text: when?.date ?? '');
    _whenType = when?.type;
    _categoryCtrl = TextEditingController(text: when?.category ?? '');
    _categoryInCtrl =
        TextEditingController(text: when?.categoryIn.join(', ') ?? '');
    _amountCtrl = TextEditingController(text: when?.amount ?? '');
    _amountInCtrl = TextEditingController(text: when?.amountIn.join(', ') ?? '');
    _notesEqCtrl = TextEditingController(text: when?.notesEquals ?? '');
    _notesAnyCtrl =
        TextEditingController(text: when?.notesContainsAny.join(', ') ?? '');

    _setType = (then?.setType?.isNotEmpty ?? false) ? then!.setType : null;
    _clearCategory = then?.setCategory == '';
    _setCategoryCtrl = TextEditingController(text: then?.setCategory ?? '');
    _setSourceCtrl = TextEditingController(text: then?.setSourceName ?? '');
    _setDestCtrl = TextEditingController(text: then?.setDestinationName ?? '');
    _addTagsCtrl = TextEditingController(text: then?.addTags.join(', ') ?? '');
  }

  @override
  void dispose() {
    for (final c in <TextEditingController>[
      _dateCtrl,
      _categoryCtrl,
      _categoryInCtrl,
      _amountCtrl,
      _amountInCtrl,
      _notesEqCtrl,
      _notesAnyCtrl,
      _setCategoryCtrl,
      _setSourceCtrl,
      _setDestCtrl,
      _addTagsCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  List<String> _list(TextEditingController c) => c.text
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  void _save() {
    final rule = CsvImportRule(
      when: CsvImportRuleCondition(
        date: _opt(_dateCtrl),
        type: _whenType,
        category: _opt(_categoryCtrl),
        categoryIn: _list(_categoryInCtrl),
        amount: _opt(_amountCtrl),
        amountIn: _list(_amountInCtrl),
        notesEquals: _opt(_notesEqCtrl),
        notesContainsAny: _list(_notesAnyCtrl),
      ),
      then: CsvImportRuleAction(
        setType: _setType,
        setCategory: _clearCategory ? '' : _opt(_setCategoryCtrl),
        setSourceName: _opt(_setSourceCtrl),
        setDestinationName: _opt(_setDestCtrl),
        addTags: _list(_addTagsCtrl),
      ),
    );
    Navigator.of(context).pop<CsvImportRule>(rule);
  }

  Widget _field(TextEditingController ctrl, String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s8),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          isDense: true,
          border: const OutlineInputBorder(borderRadius: AppRadius.br12),
        ),
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }

  Widget _typeDropdown(
    String label,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s8),
      child: DropdownButtonFormField<String?>(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          isDense: true,
          border: const OutlineInputBorder(borderRadius: AppRadius.br12),
        ),
        items: [
          DropdownMenuItem<String?>(
            value: null,
            child: Text('backup.import_config_any_unchanged'.tr()),
          ),
          for (final t in CsvImportConfig.supportedTypes)
            DropdownMenuItem<String?>(value: t, child: Text(t)),
        ],
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return FloatingGrainSheet(
      maxHeightFactor: 0.9,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s20,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.initialRule == null
                  ? 'backup.import_config_rule_add_title'.tr()
                  : 'backup.import_config_rule_edit_title'.tr(),
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.s12),
            Text('backup.import_config_rule_when'.tr(), style: textTheme.labelMedium),
            const SizedBox(height: AppSpacing.s8),
            _field(_dateCtrl, 'backup.import_config_rule_date'.tr(), 'YYYY-MM-DD'),
            _typeDropdown(
              'backup.import_config_rule_type'.tr(),
              _whenType,
              (v) => setState(() => _whenType = v),
            ),
            _field(_categoryCtrl, 'backup.import_config_rule_category'.tr(), 'Dining'),
            _field(_categoryInCtrl, 'backup.import_config_rule_category_in'.tr(), 'Dining, Cafe'),
            _field(_amountCtrl, 'backup.import_config_rule_amount'.tr(), '150.00'),
            _field(_amountInCtrl, 'backup.import_config_rule_amount_in'.tr(), '10.00, 20.00'),
            _field(_notesEqCtrl, 'backup.import_config_rule_notes_equals'.tr(), 'coffee beans'),
            _field(_notesAnyCtrl, 'backup.import_config_rule_notes_any'.tr(), 'refund, cashback'),
            const SizedBox(height: AppSpacing.s8),
            Text('backup.import_config_rule_then'.tr(), style: textTheme.labelMedium),
            const SizedBox(height: AppSpacing.s8),
            _typeDropdown(
              'backup.import_config_rule_set_type'.tr(),
              _setType,
              (v) => setState(() => _setType = v),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text('backup.import_config_rule_clear_category'.tr()),
              value: _clearCategory,
              onChanged: (v) => setState(() => _clearCategory = v ?? false),
            ),
            if (!_clearCategory)
              _field(_setCategoryCtrl, 'backup.import_config_rule_set_category'.tr(), 'Food'),
            _field(_setSourceCtrl, 'backup.import_config_rule_set_source'.tr(), 'Employer'),
            _field(_setDestCtrl, 'backup.import_config_rule_set_dest'.tr(), 'Savings'),
            _field(_addTagsCtrl, 'backup.import_config_rule_add_tags'.tr(), 'refund, auto'),
            const SizedBox(height: AppSpacing.s12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop<CsvImportRule>(),
                    child: Text('common.cancel'.tr()),
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: FilledButton(
                    onPressed: _save,
                    child: Text('common.save'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }
}
