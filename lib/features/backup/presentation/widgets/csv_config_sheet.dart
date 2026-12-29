import 'dart:convert';

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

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
  late final TextEditingController _jsonController;
  late final TextEditingController _dateFormatController;
  late final TextEditingController _delimiterController;
  late final TextEditingController _reconCatsController;
  final ValueNotifier<String> _presetId =
      ValueNotifier<String>(CsvImportPresetIds.standardFirefly);
  final ValueNotifier<String?> _errorMessage = ValueNotifier<String?>(null);
  final ValueNotifier<bool> _showJsonEditor = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _jsonController = TextEditingController();
    _dateFormatController = TextEditingController();
    _delimiterController = TextEditingController();
    _reconCatsController = TextEditingController();
    _loadFromConfig(widget.initialConfig);
  }

  @override
  void dispose() {
    _jsonController.dispose();
    _dateFormatController.dispose();
    _delimiterController.dispose();
    _reconCatsController.dispose();
    _presetId.dispose();
    _errorMessage.dispose();
    _showJsonEditor.dispose();
    super.dispose();
  }

  void _loadFromConfig(CsvImportConfig config) {
    _presetId.value = config.presetId;
    _dateFormatController.text = config.dateFormat;
    _delimiterController.text = config.transferDelimiter;
    _reconCatsController.text = config.reconciliationCategories.join(', ');
    _jsonController.text = config.toPrettyJson();
    _errorMessage.value = null;
  }

  void _applyPreset(String presetId) {
    final next = switch (presetId) {
      CsvImportPresetIds.moneyManager => CsvImportConfig.moneyManager(),
      _ => CsvImportConfig.standardFirefly(),
    };
    _loadFromConfig(next);
  }

  CsvImportConfig _buildConfigFromInputs() {
    if (_showJsonEditor.value) {
      return CsvImportConfig.parseJson(_jsonController.text);
    }
    final base = CsvImportConfig.parseJson(_jsonController.text);
    final reconCats = _reconCatsController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    return base.copyWith(
      dateFormat: _dateFormatController.text.trim().isEmpty
          ? 'iso'
          : _dateFormatController.text.trim(),
      transferDelimiter: _delimiterController.text.trim().isEmpty
          ? '->'
          : _delimiterController.text.trim(),
      reconciliationCategories: reconCats,
    );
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
      final parsed = CsvImportConfig.parseJson(content);
      _loadFromConfig(parsed);
      _showJsonEditor.value = true;
    } on FormatException catch (e) {
      _errorMessage.value = e.message;
    } catch (e) {
      _errorMessage.value = e.toString();
    }
  }

  Future<void> _copyJson() async {
    try {
      final config = _buildConfigFromInputs();
      await Clipboard.setData(ClipboardData(text: config.toPrettyJson()));
      _errorMessage.value = null;
    } on FormatException catch (e) {
      _errorMessage.value = e.message;
    }
  }

  void _save() {
    try {
      final config = _buildConfigFromInputs();
      Navigator.of(context).pop<CsvImportConfig>(config);
    } on FormatException catch (e) {
      _errorMessage.value = e.message;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return FloatingGrainSheet(
      maxHeightFactor: 0.88,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s8,
        AppSpacing.s20,
        AppSpacing.s20,
      ),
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
            const SizedBox(height: AppSpacing.s16),
            Text(
              'backup.import_config_preset_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s8),
            ValueListenableBuilder<String>(
              valueListenable: _presetId,
              builder: (context, activePreset, _) => Wrap(
                spacing: AppSpacing.s8,
                runSpacing: AppSpacing.s8,
                children: [
                  ChoiceChip(
                    label: const Text('Standard Firefly'),
                    selected:
                        activePreset == CsvImportPresetIds.standardFirefly,
                    onSelected: (_) =>
                        _applyPreset(CsvImportPresetIds.standardFirefly),
                  ),
                  ChoiceChip(
                    label: const Text('Money Manager'),
                    selected: activePreset == CsvImportPresetIds.moneyManager,
                    onSelected: (_) =>
                        _applyPreset(CsvImportPresetIds.moneyManager),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s16),
            ValueListenableBuilder<bool>(
              valueListenable: _showJsonEditor,
              builder: (context, showJson, _) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          showJson
                              ? 'backup.import_config_json_label'.tr()
                              : 'backup.import_config_options_label'.tr(),
                          style: textTheme.labelMedium,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          if (!showJson) {
                            try {
                              final updated = _buildConfigFromInputs();
                              _jsonController.text = updated.toPrettyJson();
                              _errorMessage.value = null;
                            } on FormatException catch (e) {
                              _errorMessage.value = e.message;
                            }
                          }
                          _showJsonEditor.value = !showJson;
                        },
                        icon: Icon(
                          showJson
                              ? Icons.tune_rounded
                              : Icons.data_object_rounded,
                          size: AppSpacing.iconSm,
                        ),
                        label: Text(
                          showJson
                              ? 'backup.import_config_simple_mode'.tr()
                              : 'backup.import_config_json_mode'.tr(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  if (!showJson) ...[
                    TextField(
                      controller: _dateFormatController,
                      decoration: InputDecoration(
                        labelText: 'backup.import_config_date_format'.tr(),
                        hintText: 'iso or MMM d, yyyy h:mm a',
                        border: const OutlineInputBorder(
                          borderRadius: AppRadius.br12,
                        ),
                      ),
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    TextField(
                      controller: _delimiterController,
                      decoration: InputDecoration(
                        labelText: 'backup.import_config_delimiter'.tr(),
                        hintText: '->',
                        border: const OutlineInputBorder(
                          borderRadius: AppRadius.br12,
                        ),
                      ),
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    TextField(
                      controller: _reconCatsController,
                      decoration: InputDecoration(
                        labelText: 'backup.import_config_recon_cats'.tr(),
                        hintText: 'Balance Adjustment',
                        border: const OutlineInputBorder(
                          borderRadius: AppRadius.br12,
                        ),
                      ),
                      style: textTheme.bodySmall,
                    ),
                  ] else ...[
                    Wrap(
                      spacing: AppSpacing.s8,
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
                          onPressed: _copyJson,
                          icon: const Icon(
                            Icons.copy_rounded,
                            size: AppSpacing.iconSm,
                          ),
                          label: Text('backup.import_config_copy_json'.tr()),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    TextField(
                      controller: _jsonController,
                      maxLines: 10,
                      minLines: 6,
                      decoration: const InputDecoration(
                        alignLabelWithHint: true,
                        border: OutlineInputBorder(
                          borderRadius: AppRadius.br12,
                        ),
                      ),
                      style: textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ],
              ),
            ),
            ValueListenableBuilder<String?>(
              valueListenable: _errorMessage,
              builder: (context, error, _) {
                if (error == null) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.s12),
                  child: Text(
                    error,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.expenseText,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.s16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop<CsvImportConfig>(),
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
    );
  }
}
