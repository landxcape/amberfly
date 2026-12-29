import 'dart:convert';

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';

class BackupCsvImportCard extends StatefulWidget {
  const BackupCsvImportCard({
    super.key,
    required this.onPreviewRequested,
    this.onConfigurePressed,
    this.activeConfigName,
    this.onPickError,
    this.isLoading = false,
    this.isDisabled = false,
  });

  final ValueChanged<String> onPreviewRequested;
  final VoidCallback? onConfigurePressed;
  final String? activeConfigName;
  final ValueChanged<String>? onPickError;
  final bool isLoading;
  final bool isDisabled;

  @override
  State<BackupCsvImportCard> createState() => _BackupCsvImportCardState();
}

class _BackupCsvImportCardState extends State<BackupCsvImportCard> {
  final TextEditingController _controller = TextEditingController();
  final ValueNotifier<bool> _showPasteInput = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _pickingFile = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _controller.dispose();
    _showPasteInput.dispose();
    _pickingFile.dispose();
    super.dispose();
  }

  Future<void> _pickCsvFile() async {
    if (_pickingFile.value || widget.isLoading || widget.isDisabled) return;
    _pickingFile.value = true;
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const <String>['csv'],
      );
      if (files.isEmpty) return;

      final bytes = await files.first.readAsBytes();
      final content = utf8.decode(bytes, allowMalformed: false);
      if (!mounted) return;
      widget.onPreviewRequested(content);
    } on FormatException {
      if (!mounted) return;
      widget.onPickError?.call('backup.import_decode_error'.tr());
    } catch (e) {
      if (!mounted) return;
      widget.onPickError?.call(e.toString());
    } finally {
      if (mounted) {
        _pickingFile.value = false;
      }
    }
  }

  void _previewPasted() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onPreviewRequested(text);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br20,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: ShapeDecoration(
                    color: palette.accentContainer,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Icon(
                    Icons.upload_file_rounded,
                    size: AppSpacing.iconSm,
                    color: palette.accentText,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'backup.import_title'.tr(),
                        style: textTheme.titleMedium,
                      ),
                      if (widget.activeConfigName != null)
                        Text(
                          widget.activeConfigName!,
                          style: textTheme.labelSmall?.copyWith(
                            color: palette.accentText,
                          ),
                        ),
                    ],
                  ),
                ),
                if (widget.onConfigurePressed != null)
                  IconButton(
                    onPressed: widget.isDisabled ? null : widget.onConfigurePressed,
                    icon: const Icon(Icons.tune_rounded),
                    tooltip: 'backup.import_config_title'.tr(),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              'backup.import_subtitle'.tr(),
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.s12),
            ValueListenableBuilder<bool>(
              valueListenable: _pickingFile,
              builder: (context, pickingFile, _) {
                final busy = widget.isLoading || pickingFile;
                final disabled = widget.isDisabled || busy;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: AppSpacing.minTouchTarget,
                      child: FilledButton.icon(
                        onPressed: disabled ? null : _pickCsvFile,
                        icon: busy
                            ? const SizedBox(
                                width: AppSpacing.iconSm,
                                height: AppSpacing.iconSm,
                                child: CircularProgressIndicator(strokeWidth: 2.0),
                              )
                            : const Icon(Icons.folder_open_rounded, size: AppSpacing.iconSm),
                        label: Text('backup.import_pick_action'.tr()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    ValueListenableBuilder<bool>(
                      valueListenable: _showPasteInput,
                      builder: (context, showPasteInput, _) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: widget.isDisabled
                                  ? null
                                  : () => _showPasteInput.value = !_showPasteInput.value,
                              icon: Icon(
                                showPasteInput
                                    ? Icons.expand_less_rounded
                                    : Icons.content_paste_rounded,
                                size: AppSpacing.iconSm,
                              ),
                              label: Text('backup.import_paste_toggle'.tr()),
                            ),
                          ),
                          if (showPasteInput) ...[
                            const SizedBox(height: AppSpacing.s6),
                            TextField(
                              controller: _controller,
                              enabled: !disabled,
                              maxLines: 6,
                              minLines: 4,
                              decoration: InputDecoration(
                                hintText: 'backup.import_paste_hint'.tr(),
                                alignLabelWithHint: true,
                                border: const OutlineInputBorder(
                                  borderRadius: AppRadius.br12,
                                ),
                              ),
                              style: textTheme.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.s12),
                            SizedBox(
                              width: double.infinity,
                              height: AppSpacing.minTouchTarget,
                              child: ValueListenableBuilder<TextEditingValue>(
                                valueListenable: _controller,
                                builder: (context, value, _) => OutlinedButton.icon(
                                  onPressed: disabled || value.text.trim().isEmpty
                                      ? null
                                      : _previewPasted,
                                  icon: const Icon(Icons.preview_rounded, size: AppSpacing.iconSm),
                                  label: Text('backup.import_preview_action'.tr()),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
    );
  }
}
