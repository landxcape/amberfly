import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class BackupSummaryCard extends StatelessWidget {
  const BackupSummaryCard({
    super.key,
    required this.summary,
  });

  final BackupSummaryEntity summary;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final metrics = [
      _SummaryMetric(
        label: 'backup.transactions_count'.tr(),
        value: summary.transactionCount.toString(),
        brightness: brightness,
      ),
      _SummaryMetric(
        label: 'backup.accounts_count'.tr(),
        value: summary.accountCount.toString(),
        brightness: brightness,
      ),
      _SummaryMetric(
        label: 'backup.categories_count'.tr(),
        value: summary.categoryCount.toString(),
        brightness: brightness,
      ),
      _SummaryMetric(
        label: 'backup.pending_sync_count'.tr(),
        value: summary.pendingSyncCount.toString(),
        brightness: brightness,
      ),
    ];

    return GrainSurface(
      color: Color.lerp(
        palette.surface,
        palette.accentContainer,
        isDark ? 0.35 : 0.55,
      )!,
      borderRadius: AppRadius.br20,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'backup.summary_title'.tr(),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.s12),
          LayoutBuilder(
            builder: (context, constraints) {
              final stackVertically = constraints.maxWidth < 260 ||
                  MediaQuery.textScalerOf(context).scale(1.0) >= 1.5;
              if (stackVertically) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    metrics[0],
                    const SizedBox(height: AppSpacing.s12),
                    metrics[1],
                    const SizedBox(height: AppSpacing.s12),
                    metrics[2],
                    const SizedBox(height: AppSpacing.s12),
                    metrics[3],
                  ],
                );
              }
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: metrics[0]),
                      const SizedBox(width: AppSpacing.s12),
                      Expanded(child: metrics[1]),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: metrics[2]),
                      const SizedBox(width: AppSpacing.s12),
                      Expanded(child: metrics[3]),
                    ],
                  ),
                ],
              );
            },
          ),
            if (summary.lastExportedPath != null) ...[
              const SizedBox(height: AppSpacing.s12),
              Text(
                'backup.last_exported'.tr(
                  namedArgs: <String, String>{'path': summary.lastExportedPath!},
                ),
                style: textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.brightness,
  });

  final String label;
  final String value;
  final Brightness brightness;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: '$label: $value',
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
        decoration: ShapeDecoration(
          color: palette.surface.withValues(
            alpha: brightness == Brightness.dark ? 0.50 : 0.72,
          ),
          shape: const RoundedSuperellipseBorder(
            borderRadius: AppRadius.br12,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: AppTextTheme.tabular(
                textTheme.titleLarge?.copyWith(color: palette.textPrimary) ??
                    TextStyle(color: palette.textPrimary),
              ),
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              label,
              style: textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
