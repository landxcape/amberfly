import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class TagBreakdownList extends StatelessWidget {
  const TagBreakdownList({
    super.key,
    required this.items,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    required this.onTagTap,
  });

  final List<TagBreakdownItem> items;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final ValueChanged<String> onTagTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return EmptyStateView(
        icon: Icons.label_outline_rounded,
        title: 'analysis.tags_empty'.tr(),
        message: 'analysis.empty_message'.tr(),
      );
    }

    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final hairline = palette.border.withValues(alpha: 0.45);

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0)
            Divider(
              height: AppSpacing.hairlineBorder,
              thickness: AppSpacing.hairlineBorder,
              color: hairline,
              indent: AppSpacing.s12,
              endIndent: AppSpacing.s12,
            ),
          _TagRow(
            item: items[i],
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
            obscured: obscured,
            palette: palette,
            textTheme: textTheme,
            onTap: () => onTagTap(items[i].tag),
          ),
        ],
      ],
    );
  }
}

class _TagRow extends StatelessWidget {
  const _TagRow({
    required this.item,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    required this.palette,
    required this.textTheme,
    required this.onTap,
  });

  final TagBreakdownItem item;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final amount = obscured
        ? '••••'
        : MoneyUtils.format(
            item.amountMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          );
    final pct = (item.share * 100).round();

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.br12,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.label_outline_rounded,
                  size: AppSpacing.iconSm,
                  color: palette.accentText,
                ),
                const SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: Text(
                    '#${item.tag}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: palette.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
                Text(
                  amount,
                  style: AppTextTheme.tabular(
                    (textTheme.bodyMedium ?? const TextStyle()).copyWith(
                      color: palette.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s6),
            Row(
              children: [
                Expanded(
                  child: ClipRSuperellipse(
                    borderRadius: AppRadius.brStadium,
                    child: LinearProgressIndicator(
                      value: item.share.clamp(0.0, 1.0),
                      minHeight: 4,
                      color: palette.secondary,
                      backgroundColor: palette.raisedSurface,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
                Text(
                  '${item.transactionCount} tx · $pct%',
                  style: textTheme.labelSmall?.copyWith(
                    color: palette.textSecondary,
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
