import 'dart:convert';

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/presentation/widgets/csv_config_editors.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:csv/csv.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class CsvConfigSheet extends StatefulWidget {
  const CsvConfigSheet({
    super.key,
    required this.initialConfig,
  });

  final CsvImportConfig initialConfig;

  @override
  State<CsvConfigSheet> createState() => _CsvConfigSheetState();
}

class _CsvConfigSheetState extends State<CsvConfigSheet> {
  late CsvImportConfig _config;
  late bool _singleAccountMode;
  List<String> _detectedHeaders = const <String>[];
  String? _errorMessage;
  String? _statusMessage;
  bool _showJsonEditor = false;

  late final TextEditingController _jsonController;
  late final TextEditingController _nameController;
  late final TextEditingController _colTypeController;
  late final TextEditingController _colDateController;
  late final TextEditingController _colAmountController;
  late final TextEditingController _colSourceController;
  late final TextEditingController _colDestController;
  late final TextEditingController _colAccountController;
  late final TextEditingController _colCurrencyController;
  late final TextEditingController _colCategoryController;
  late final TextEditingController _colDescController;
  late final TextEditingController _colNotesController;
  late final TextEditingController _colExternalIdController;
  late final TextEditingController _colTagsController;
  late final TextEditingController _delimiterController;
  late final TextEditingController _emptyCatsController;
  late final TextEditingController _defaultDepositSourceController;
  late final TextEditingController _defaultWithdrawalDestController;
  late final TextEditingController _reconCatsController;

  List<TextEditingController> get _allControllers => <TextEditingController>[
        _jsonController,
        _nameController,
        _colTypeController,
        _colDateController,
        _colAmountController,
        _colSourceController,
        _colDestController,
        _colAccountController,
        _colCurrencyController,
        _colCategoryController,
        _colDescController,
        _colNotesController,
        _colExternalIdController,
        _colTagsController,
        _delimiterController,
        _emptyCatsController,
        _defaultDepositSourceController,
        _defaultWithdrawalDestController,
        _reconCatsController,
      ];

  @override
  void initState() {
    super.initState();
    _jsonController = TextEditingController();
    _nameController = TextEditingController();
    _colTypeController = TextEditingController();
    _colDateController = TextEditingController();
    _colAmountController = TextEditingController();
    _colSourceController = TextEditingController();
    _colDestController = TextEditingController();
    _colAccountController = TextEditingController();
    _colCurrencyController = TextEditingController();
    _colCategoryController = TextEditingController();
    _colDescController = TextEditingController();
    _colNotesController = TextEditingController();
    _colExternalIdController = TextEditingController();
    _colTagsController = TextEditingController();
    _delimiterController = TextEditingController();
    _emptyCatsController = TextEditingController();
    _defaultDepositSourceController = TextEditingController();
    _defaultWithdrawalDestController = TextEditingController();
    _reconCatsController = TextEditingController();
    _loadFromConfig(widget.initialConfig);
  }

  @override
  void dispose() {
    for (final c in _allControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _loadFromConfig(CsvImportConfig config) {
    _config = config;
    final cols = config.columns;
    _singleAccountMode = cols.usesSingleAccountColumn;
    _nameController.text = config.name;
    _colTypeController.text = cols.type;
    _colDateController.text = cols.date;
    _colAmountController.text = cols.amount;
    _colSourceController.text = cols.sourceName ?? '';
    _colDestController.text = cols.destinationName ?? '';
    _colAccountController.text = cols.account ?? '';
    _colCurrencyController.text = cols.currencyCode ?? '';
    _colCategoryController.text = cols.categoryName ?? '';
    _colDescController.text = cols.description ?? '';
    _colNotesController.text = cols.notes ?? '';
    _colExternalIdController.text = cols.externalId ?? '';
    _colTagsController.text = cols.tags ?? '';
    _delimiterController.text = config.transferDelimiter;
    _emptyCatsController.text = config.emptyCategoryValues.join(', ');
    _defaultDepositSourceController.text = config.defaultDepositSource;
    _defaultWithdrawalDestController.text = config.defaultWithdrawalDestination;
    _reconCatsController.text = config.reconciliationCategories.join(', ');
    _jsonController.text = config.toPrettyJson();
    _errorMessage = null;
  }

  String? _optText(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  List<String> _csvList(TextEditingController c) => c.text
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  CsvImportConfig _syncFromGuiInputs({bool markCustom = false}) {
    final columns = CsvImportColumns(
      type: _optText(_colTypeController) ?? 'type',
      date: _optText(_colDateController) ?? 'date',
      amount: _optText(_colAmountController) ?? 'amount',
      currencyCode: _optText(_colCurrencyController),
      sourceName: _singleAccountMode ? null : _optText(_colSourceController),
      destinationName: _singleAccountMode ? null : _optText(_colDestController),
      account: _singleAccountMode ? _optText(_colAccountController) : null,
      categoryName: _optText(_colCategoryController),
      description: _optText(_colDescController),
      notes: _optText(_colNotesController),
      externalId: _optText(_colExternalIdController),
      tags: _optText(_colTagsController),
    );
    final next = _config.copyWith(
      presetId: markCustom ? CsvImportPresetIds.custom : _config.presetId,
      name: _optText(_nameController) ?? 'Custom',
      columns: columns,
      transferDelimiter: _optText(_delimiterController) ?? '->',
      emptyCategoryValues: _csvList(_emptyCatsController),
      defaultDepositSource:
          _optText(_defaultDepositSourceController) ?? 'General Income',
      defaultWithdrawalDestination:
          _optText(_defaultWithdrawalDestController) ?? 'General Expense',
      reconciliationCategories: _csvList(_reconCatsController),
    );
    _config = next;
    return next;
  }

  CsvImportConfig _buildConfigFromActiveMode() {
    if (_showJsonEditor) {
      final parsed = CsvImportConfig.parseJson(
        _jsonController.text,
        strict: true,
      );
      _config = parsed;
      return parsed;
    }
    return _syncFromGuiInputs();
  }

  Future<bool> _confirmReplaceIfCustom() async {
    final current = _showJsonEditor ? _config : _syncFromGuiInputs();
    if (!current.hasCustomizations) return true;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('backup.import_config_replace_title'.tr()),
        content: Text('backup.import_config_replace_body'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('common.cancel'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text('backup.import_config_replace_confirm'.tr()),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _applyPreset(String presetId) async {
    if (!await _confirmReplaceIfCustom() || !mounted) return;
    final next = switch (presetId) {
      CsvImportPresetIds.moneyManager => CsvImportConfig.moneyManager(),
      _ => CsvImportConfig.standardFirefly(),
    };
    setState(() {
      _statusMessage = null;
      _loadFromConfig(next);
    });
  }

  void _toggleMode() {
    setState(() {
      _statusMessage = null;
      if (!_showJsonEditor) {
        final updated = _syncFromGuiInputs();
        _jsonController.text = updated.toPrettyJson();
        _errorMessage = null;
        _showJsonEditor = true;
      } else {
        try {
          final parsed = CsvImportConfig.parseJson(
            _jsonController.text,
            strict: true,
          );
          _loadFromConfig(parsed);
          _showJsonEditor = false;
        } on FormatException catch (e) {
          _errorMessage = e.message;
        }
      }
    });
  }

  Future<void> _pickConfigJson() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const <String>['json'],
      );
      if (files.isEmpty) return;
      final bytes = await files.first.readAsBytes();
      final content = utf8.decode(bytes, allowMalformed: false);
      final parsed = CsvImportConfig.parseJson(content, strict: true);
      if (!mounted) return;
      setState(() {
        _statusMessage = null;
        _loadFromConfig(parsed);
        _showJsonEditor = true;
      });
    } on FormatException catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.toString());
    }
  }

  Future<void> _pickSampleCsv() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const <String>['csv'],
      );
      if (files.isEmpty) return;
      final bytes = await files.first.readAsBytes();
      var content = utf8.decode(bytes, allowMalformed: false);
      if (content.startsWith('\uFEFF')) content = content.substring(1);
      final rows = Csv(autoDetect: false).decode(content);
      if (rows.isEmpty) {
        throw const FormatException('Sample CSV has no header row.');
      }
      final headers = rows.first
          .map((e) => e.toString().trim())
          .where((e) => e.isNotEmpty)
          .toList();
      if (!mounted) return;
      setState(() {
        _detectedHeaders = headers;
        _autoMapHeaders(headers);
        _errorMessage = null;
        _statusMessage = 'Detected ${headers.length} column header(s).';
      });
    } on FormatException catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.toString());
    }
  }

  void _autoMapHeaders(List<String> headers) {
    String? find(List<String> aliases) {
      for (final h in headers) {
        final lower = h.toLowerCase();
        if (aliases.contains(lower)) return h;
      }
      return null;
    }

    void assign(TextEditingController c, List<String> aliases) {
      final match = find(aliases);
      if (match != null) c.text = match;
    }

    assign(_colDateController, <String>['date', 'time', 'timestamp', 'date_time']);
    assign(_colTypeController, <String>['type', 'tx_type', 'transaction_type']);
    assign(_colAmountController, <String>['amount', 'value', 'sum']);
    assign(_colCurrencyController, <String>['currency_code', 'currency', 'ccy']);
    assign(_colCategoryController, <String>['category_name', 'category', 'cat']);
    assign(_colDescController, <String>['description', 'desc', 'title', 'payee']);
    assign(_colNotesController, <String>['notes', 'note', 'memo', 'remark']);
    assign(_colExternalIdController, <String>['external_id', 'id', 'ref', 'reference']);
    assign(_colTagsController, <String>['tags', 'tag', 'labels']);

    final src = find(<String>['source_name', 'source', 'from', 'from_account']);
    final dst = find(<String>['destination_name', 'destination', 'to', 'to_account']);
    final single = find(<String>['account', 'wallet']);
    if (src != null || dst != null) {
      _singleAccountMode = false;
      if (src != null) _colSourceController.text = src;
      if (dst != null) _colDestController.text = dst;
    } else if (single != null) {
      _singleAccountMode = true;
      _colAccountController.text = single;
    }
    _syncFromGuiInputs(markCustom: true);
  }

  Future<void> _copyText(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    setState(() {
      _errorMessage = null;
      _statusMessage = 'backup.import_config_copied'.tr();
    });
  }

  Future<void> _copyCurrentJson() async {
    try {
      final config = _buildConfigFromActiveMode();
      await _copyText(config.toPrettyJson());
    } on FormatException catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    }
  }

  Future<void> _exportJson() async {
    try {
      final config = _buildConfigFromActiveMode();
      final slug = config.name
          .trim()
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
          .replaceAll(RegExp(r'^_+|_+$'), '');
      final fileName = '${slug.isEmpty ? 'csv_import' : slug}_config.json';
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[
            XFile.fromData(
              utf8.encode(config.toPrettyJson()),
              mimeType: 'application/json',
              name: fileName,
            ),
          ],
          text: config.name,
        ),
      );
      if (!mounted) return;
      setState(() => _errorMessage = null);
    } on FormatException catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.toString());
    }
  }

  Widget _headerAssignChip(String header, TextTheme textTheme) {
    final targets = <(String, TextEditingController)>[
      ('backup.import_config_target_type'.tr(), _colTypeController),
      ('backup.import_config_target_date'.tr(), _colDateController),
      ('backup.import_config_target_amount'.tr(), _colAmountController),
      if (_singleAccountMode)
        ('backup.import_config_target_account'.tr(), _colAccountController)
      else ...[
        ('backup.import_config_target_source'.tr(), _colSourceController),
        ('backup.import_config_target_destination'.tr(), _colDestController),
      ],
      ('backup.import_config_target_currency'.tr(), _colCurrencyController),
      ('backup.import_config_target_category'.tr(), _colCategoryController),
      ('backup.import_config_target_description'.tr(), _colDescController),
      ('backup.import_config_target_notes'.tr(), _colNotesController),
      ('backup.import_config_target_external_id'.tr(), _colExternalIdController),
      ('backup.import_config_target_tags'.tr(), _colTagsController),
    ];

    return PopupMenuButton<TextEditingController>(
      tooltip: 'backup.import_config_assign_tooltip'.tr(
        namedArgs: <String, String>{'header': header},
      ),
      onSelected: (controller) => setState(() {
        controller.text = header;
        _config = _syncFromGuiInputs(markCustom: true);
        _statusMessage = 'backup.import_config_assigned'.tr(
          namedArgs: <String, String>{'header': header},
        );
      }),
      itemBuilder: (_) => [
        for (final (label, controller) in targets)
          PopupMenuItem<TextEditingController>(
            value: controller,
            child: Text('$label <- $header'),
          ),
      ],
      child: Chip(
        label: Text(header, style: textTheme.labelSmall),
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  Future<void> _editRule({int? index}) async {
    final existing = index != null ? _config.rules[index] : null;
    final updated = await showFloatingGrainSheet<CsvImportRule>(
      context: context,
      builder: (_) => CsvRuleEditorSheet(initialRule: existing),
    );
    if (updated == null || !mounted) return;
    final nextRules = List<CsvImportRule>.from(_config.rules);
    if (index != null) {
      nextRules[index] = updated;
    } else {
      nextRules.add(updated);
    }
    setState(() {
      _config = _syncFromGuiInputs(markCustom: true).copyWith(rules: nextRules);
    });
  }

  void _moveRule(int index, int delta) {
    final target = index + delta;
    if (target < 0 || target >= _config.rules.length) return;
    final nextRules = List<CsvImportRule>.from(_config.rules);
    final item = nextRules.removeAt(index);
    nextRules.insert(target, item);
    setState(() {
      _config = _syncFromGuiInputs(markCustom: true).copyWith(rules: nextRules);
    });
  }

  void _deleteRule(int index) {
    final nextRules = List<CsvImportRule>.from(_config.rules)..removeAt(index);
    setState(() {
      _config = _syncFromGuiInputs(markCustom: true).copyWith(rules: nextRules);
    });
  }

  void _save() {
    try {
      final config = _buildConfigFromActiveMode();
      Navigator.of(context).pop<CsvImportConfig>(config);
    } on FormatException catch (e) {
      setState(() => _errorMessage = e.message);
    }
  }

  Widget _field(TextEditingController ctrl, String label, {String? hint}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s8),
      child: TextField(
        controller: ctrl,
        onChanged: (_) => _config = _config.copyWith(
          presetId: CsvImportPresetIds.custom,
        ),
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

  List<String> get _dateFormatOptions {
    final current = _config.dateFormat;
    if (CsvImportConfig.supportedDateFormats.contains(current)) {
      return CsvImportConfig.supportedDateFormats;
    }
    return <String>[current, ...CsvImportConfig.supportedDateFormats];
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final aliasCount = _config.reconciliationCategories.length +
        _config.expenseCategoryAliases.length +
        _config.expenseAccountAliases.length +
        _config.revenueAccountAliases.length;

    return FloatingGrainSheet(
      maxHeightFactor: 0.92,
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
            Row(
              children: [
                Expanded(
                  child: Text(
                    'backup.import_config_title'.tr(),
                    style: textTheme.titleLarge,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      _applyPreset(CsvImportPresetIds.standardFirefly),
                  child: Text('backup.import_config_reset'.tr()),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s4),
            Text(
              'backup.import_config_subtitle'.tr(),
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.s12),
            Text(
              'backup.import_config_preset_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                ChoiceChip(
                  label: Text('backup.import_config_preset_standard'.tr()),
                  selected:
                      _config.presetId == CsvImportPresetIds.standardFirefly,
                  onSelected: (_) =>
                      _applyPreset(CsvImportPresetIds.standardFirefly),
                ),
                ChoiceChip(
                  label: Text('backup.import_config_preset_money_manager'.tr()),
                  selected: _config.presetId == CsvImportPresetIds.moneyManager,
                  onSelected: (_) =>
                      _applyPreset(CsvImportPresetIds.moneyManager),
                ),
                if (_config.presetId == CsvImportPresetIds.custom)
                  ChoiceChip(
                    label: Text('backup.import_config_preset_custom'.tr()),
                    selected: true,
                    onSelected: null,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.s12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _showJsonEditor
                        ? 'backup.import_config_json_label'.tr()
                        : 'backup.import_config_options_label'.tr(),
                    style: textTheme.labelMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: _toggleMode,
                  icon: Icon(
                    _showJsonEditor
                        ? Icons.tune_rounded
                        : Icons.data_object_rounded,
                    size: AppSpacing.iconSm,
                  ),
                  label: Text(
                    _showJsonEditor
                        ? 'backup.import_config_simple_mode'.tr()
                        : 'backup.import_config_json_mode'.tr(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            if (!_showJsonEditor) ...[
              _field(_nameController, 'backup.import_config_profile_name'.tr()),
              OutlinedButton.icon(
                onPressed: _pickSampleCsv,
                icon: const Icon(Icons.table_chart_rounded, size: AppSpacing.iconSm),
                label: Text('backup.import_config_sample_csv'.tr()),
              ),
              if (_detectedHeaders.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.s8),
                Wrap(
                  spacing: AppSpacing.s6,
                  runSpacing: AppSpacing.s6,
                  children: [
                    for (final h in _detectedHeaders)
                      _headerAssignChip(h, textTheme),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.s8),
              ExpansionTile(
                title: Text('backup.import_config_section_columns'.tr()),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(top: AppSpacing.s8),
                children: [
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text('backup.import_config_dual_account'.tr()),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text('backup.import_config_single_account'.tr()),
                      ),
                    ],
                    selected: <bool>{_singleAccountMode},
                    onSelectionChanged: (sel) => setState(() {
                      _singleAccountMode = sel.first;
                      _config = _syncFromGuiInputs(markCustom: true);
                    }),
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  _field(_colTypeController, 'backup.import_config_col_type'.tr(), hint: 'type'),
                  _field(_colDateController, 'backup.import_config_col_date'.tr(), hint: 'date'),
                  _field(_colAmountController, 'backup.import_config_col_amount'.tr(), hint: 'amount'),
                  if (_singleAccountMode) ...[
                    _field(_colAccountController, 'backup.import_config_col_account'.tr(), hint: 'ACCOUNT'),
                    _field(
                      _delimiterController,
                      'backup.import_config_delimiter'.tr(),
                      hint: '->',
                    ),
                  ] else ...[
                    _field(_colSourceController, 'backup.import_config_col_source'.tr(), hint: 'source_name'),
                    _field(_colDestController, 'backup.import_config_col_destination'.tr(), hint: 'destination_name'),
                  ],
                  _field(_colCurrencyController, 'backup.import_config_col_currency'.tr(), hint: 'currency_code'),
                  _field(_colCategoryController, 'backup.import_config_col_category'.tr(), hint: 'category_name'),
                  _field(_colDescController, 'backup.import_config_col_description'.tr(), hint: 'description'),
                  _field(_colNotesController, 'backup.import_config_col_notes'.tr(), hint: 'notes'),
                  _field(_colExternalIdController, 'backup.import_config_col_external_id'.tr(), hint: 'external_id'),
                  _field(_colTagsController, 'backup.import_config_col_tags'.tr(), hint: 'tags'),
                ],
              ),
              ExpansionTile(
                title: Text('backup.import_config_section_parsing'.tr()),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(top: AppSpacing.s8),
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: _config.dateFormat,
                    decoration: InputDecoration(
                      labelText: 'backup.import_config_date_format'.tr(),
                      isDense: true,
                      border: const OutlineInputBorder(
                        borderRadius: AppRadius.br12,
                      ),
                    ),
                    items: [
                      for (final fmt in _dateFormatOptions)
                        DropdownMenuItem<String>(
                          value: fmt,
                          child: Text(fmt == 'iso' ? 'iso (ISO 8601)' : fmt),
                        ),
                    ],
                    onChanged: (next) {
                      if (next == null) return;
                      setState(() {
                        _config = _syncFromGuiInputs(markCustom: true)
                            .copyWith(dateFormat: next);
                      });
                    },
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  CsvMapEntryList(
                    title: 'backup.import_config_type_mapping'.tr(),
                    entries: _config.typeMapping,
                    keyHint: 'backup.import_config_type_key_hint'.tr(),
                    valueHint: 'backup.import_config_type_value_hint'.tr(),
                    valueOptions: CsvImportConfig.supportedTypes.toList(),
                    onChanged: (next) => setState(() {
                      _config = _syncFromGuiInputs(markCustom: true)
                          .copyWith(typeMapping: next);
                    }),
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  _field(
                    _emptyCatsController,
                    'backup.import_config_empty_cats'.tr(),
                    hint: '-',
                  ),
                  _field(
                    _defaultDepositSourceController,
                    'backup.import_config_default_deposit_source'.tr(),
                    hint: 'General Income',
                  ),
                  _field(
                    _defaultWithdrawalDestController,
                    'backup.import_config_default_withdrawal_dest'.tr(),
                    hint: 'General Expense',
                  ),
                ],
              ),
              ExpansionTile(
                title: Text(
                  '${'backup.import_config_section_aliases'.tr()} ($aliasCount)',
                ),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(top: AppSpacing.s8),
                children: [
                  _field(
                    _reconCatsController,
                    'backup.import_config_recon_cats'.tr(),
                    hint: 'Balance Adjustment',
                  ),
                  CsvMapEntryList(
                    title: 'backup.import_config_exp_cat_aliases'.tr(),
                    entries: _config.expenseCategoryAliases,
                    keyHint: 'backup.import_config_csv_cat_hint'.tr(),
                    valueHint: 'backup.import_config_firefly_cat_hint'.tr(),
                    onChanged: (next) => setState(() {
                      _config = _syncFromGuiInputs(markCustom: true)
                          .copyWith(expenseCategoryAliases: next);
                    }),
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  CsvMapEntryList(
                    title: 'backup.import_config_exp_acct_aliases'.tr(),
                    entries: _config.expenseAccountAliases,
                    keyHint: 'backup.import_config_csv_cat_hint'.tr(),
                    valueHint: 'backup.import_config_firefly_exp_hint'.tr(),
                    onChanged: (next) => setState(() {
                      _config = _syncFromGuiInputs(markCustom: true)
                          .copyWith(expenseAccountAliases: next);
                    }),
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  CsvMapEntryList(
                    title: 'backup.import_config_rev_acct_aliases'.tr(),
                    entries: _config.revenueAccountAliases,
                    keyHint: 'backup.import_config_csv_cat_hint'.tr(),
                    valueHint: 'backup.import_config_firefly_rev_hint'.tr(),
                    onChanged: (next) => setState(() {
                      _config = _syncFromGuiInputs(markCustom: true)
                          .copyWith(revenueAccountAliases: next);
                    }),
                  ),
                  const SizedBox(height: AppSpacing.s8),
                ],
              ),
              ExpansionTile(
                title: Text(
                  '${'backup.import_config_section_rules'.tr()} (${_config.rules.length})',
                ),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(top: AppSpacing.s8),
                children: [
                  for (var i = 0; i < _config.rules.length; i++)
                    Card(
                      margin: const EdgeInsets.only(bottom: AppSpacing.s8),
                      child: ListTile(
                        dense: true,
                        title: Text(
                          formatCsvRuleSummary(_config.rules[i]),
                          style: textTheme.bodySmall,
                        ),
                        onTap: () => _editRule(index: i),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                              onPressed: i == 0 ? null : () => _moveRule(i, -1),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.arrow_downward_rounded, size: 18),
                              onPressed: i == _config.rules.length - 1
                                  ? null
                                  : () => _moveRule(i, 1),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.delete_outline_rounded, size: 18),
                              onPressed: () => _deleteRule(i),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
                      onPressed: () => _editRule(),
                      icon: const Icon(Icons.add_rounded, size: AppSpacing.iconSm),
                      label: Text('backup.import_config_add_rule'.tr()),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s8),
                ],
              ),
            ] else ...[
              Wrap(
                spacing: AppSpacing.s8,
                runSpacing: AppSpacing.s8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _pickConfigJson,
                    icon: const Icon(
                      Icons.file_open_rounded,
                      size: AppSpacing.iconSm,
                    ),
                    label: Text('backup.import_config_pick_json'.tr()),
                  ),
                  OutlinedButton.icon(
                    onPressed: _copyCurrentJson,
                    icon: const Icon(
                      Icons.copy_rounded,
                      size: AppSpacing.iconSm,
                    ),
                    label: Text('backup.import_config_copy_json'.tr()),
                  ),
                  OutlinedButton.icon(
                    onPressed: _exportJson,
                    icon: const Icon(
                      Icons.ios_share_rounded,
                      size: AppSpacing.iconSm,
                    ),
                    label: Text('backup.import_config_export_json'.tr()),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _copyText(
                      CsvImportConfig.sampleTemplate().toPrettyJson(),
                    ),
                    icon: const Icon(
                      Icons.description_outlined,
                      size: AppSpacing.iconSm,
                    ),
                    label: Text('backup.import_config_copy_template'.tr()),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s8),
              TextField(
                controller: _jsonController,
                maxLines: 14,
                minLines: 8,
                decoration: const InputDecoration(
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(borderRadius: AppRadius.br12),
                ),
                style: textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
              ),
            ],
            if (_statusMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.s8),
                child: Text(
                  _statusMessage!,
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.accentText,
                  ),
                ),
              ),
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.s8),
                child: Text(
                  _errorMessage!,
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.expenseText,
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.s16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        Navigator.of(context).pop<CsvImportConfig>(),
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
