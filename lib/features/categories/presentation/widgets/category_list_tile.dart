import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class CategoryListTile extends StatelessWidget {
  const CategoryListTile({
    super.key,
    required this.category,
    this.onTap,
  });

  final CategoryEntity category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final resolved = CategoryIconMap.resolve(
      category.name,
      palette,
      iconKey: category.iconKey,
    );
    final swatchColor = _parseHexColor(category.color) ?? resolved.color;
    final iconInk = AppColors.ensureContrast(
      swatchColor,
      palette.bg,
      lighten: isDark,
    );
    final notes = category.notes?.trim();

    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
          vertical: AppSpacing.s12,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: ShapeDecoration(
                color: swatchColor.withValues(alpha: 0.14),
                shape: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
              ),
              alignment: Alignment.center,
              child: Icon(
                resolved.icon,
                size: AppSpacing.iconSm,
                color: iconInk,
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (notes != null && notes.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      notes,
                      style: textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (category.isPendingSync) ...[
              const SizedBox(width: AppSpacing.s8),
              Semantics(
                label: 'common.pending_sync'.tr(),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: AppSpacing.iconXs,
                      color: palette.pendingText,
                    ),
                    const SizedBox(width: AppSpacing.s4),
                    Text(
                      'common.pending_sync'.tr(),
                      style: textTheme.labelSmall?.copyWith(
                        color: palette.pendingText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (onTap == null) return row;

    return Semantics(
      button: true,
      label: category.name,
      child: InkWell(
        onTap: onTap,
        customBorder: const RoundedSuperellipseBorder(),
        child: row,
      ),
    );
  }

  static Color? _parseHexColor(String? raw) {
    if (raw == null) return null;
    final cleaned = raw.trim().replaceAll('#', '');
    if (cleaned.length != 6 && cleaned.length != 8) return null;
    final hex = cleaned.length == 6 ? 'FF$cleaned' : cleaned;
    final value = int.tryParse(hex, radix: 16);
    if (value == null) return null;
    return Color(value);
  }
}
