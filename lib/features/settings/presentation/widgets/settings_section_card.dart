import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Open-canvas grouped section with inset hairline dividers between children.
class SettingsSectionCard extends StatelessWidget {
  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dividerColor = palette.border.withValues(alpha: 0.45);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.s8),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: textTheme.labelMedium?.copyWith(
                color: palette.textSecondary,
              ),
            ),
          ),
        ),
        Column(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0)
                Divider(
                  height: AppSpacing.hairlineBorder,
                  thickness: AppSpacing.hairlineBorder,
                  color: dividerColor,
                  indent: children[i - 1] is SettingsInfoRow ||
                          children[i] is SettingsInfoRow
                      ? AppSpacing.s0
                      : AppSpacing.iconBadgeSize + AppSpacing.s12,
                ),
              children[i],
            ],
          ],
        ),
        Divider(
          height: AppSpacing.hairlineBorder,
          thickness: AppSpacing.hairlineBorder,
          color: dividerColor,
        ),
      ],
    );
  }
}

/// Accessible row with >=48dp touch target for navigation or action items.
class SettingsActionTile extends StatelessWidget {
  const SettingsActionTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconColor,
    this.badgeColor,
    this.semanticLabel,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? badgeColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s12,
        ),
        child: Row(
          children: [
            Container(
              width: AppSpacing.iconBadgeSize,
              height: AppSpacing.iconBadgeSize,
              decoration: ShapeDecoration(
                color: badgeColor ?? palette.raisedSurface,
                shape: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
              ),
              child: Icon(
                icon,
                size: AppSpacing.iconSm,
                color: iconColor ?? palette.textSecondary,
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: textTheme.bodyLarge,
                  ),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      subtitle!,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.s8),
              trailing!,
            ],
          ],
        ),
      ),
    );

    if (onTap == null) {
      return Semantics(
        label: semanticLabel,
        child: content,
      );
    }

    return Semantics(
      button: true,
      label: semanticLabel,
      child: InkWell(
        onTap: onTap,
        child: content,
      ),
    );
  }
}

/// Read-only label/value row for instance metadata.
class SettingsInfoRow extends StatelessWidget {
  const SettingsInfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s12,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: textTheme.bodyLarge,
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.end,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: palette.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
