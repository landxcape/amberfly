import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class BackupRestoreCard extends StatefulWidget {
  const BackupRestoreCard({
    super.key,
    required this.onRestoreRequested,
    this.isLoading = false,
    this.isDisabled = false,
  });

  final ValueChanged<String> onRestoreRequested;
  final bool isLoading;
  final bool isDisabled;

  @override
  State<BackupRestoreCard> createState() => _BackupRestoreCardState();
}

class _BackupRestoreCardState extends State<BackupRestoreCard> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onRestoreRequested(text);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final badgeBg = Color.lerp(
      palette.surface,
      palette.secondary,
      isDark ? 0.22 : 0.16,
    )!;
    final badgeFg = AppColors.ensureContrast(
      palette.secondary,
      badgeBg,
      lighten: isDark,
    );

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
                    color: badgeBg,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Icon(
                    Icons.restore_rounded,
                    size: AppSpacing.iconSm,
                    color: badgeFg,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Text(
                    'backup.restore_title'.tr(),
                    style: textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              'backup.restore_subtitle'.tr(),
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.s12),
            Text(
              'backup.paste_json_label'.tr(),
              style: textTheme.labelMedium,
            ),
            const SizedBox(height: AppSpacing.s6),
            TextField(
              controller: _controller,
              enabled: !widget.isDisabled && !widget.isLoading,
              maxLines: 6,
              minLines: 4,
              decoration: InputDecoration(
                hintText: 'backup.paste_json_hint'.tr(),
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
                  onPressed: widget.isDisabled || widget.isLoading || value.text.trim().isEmpty
                      ? null
                      : _handleSubmit,
                  icon: widget.isLoading
                      ? const SizedBox(
                          width: AppSpacing.iconSm,
                          height: AppSpacing.iconSm,
                          child: CircularProgressIndicator(strokeWidth: 2.0),
                        )
                      : const Icon(Icons.restore_rounded, size: AppSpacing.iconSm),
                  label: Text('backup.restore_action'.tr()),
                ),
              ),
            ),
          ],
        ),
    );
  }
}
