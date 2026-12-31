import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/smooth_switcher.dart';
import 'package:material_ui/material_ui.dart';

enum SyncBadgeKind {
  synced,
  pending,
  offline,
  serverUnreachable,
  authFailed,
  notConfigured,
  syncing,
  failed,
}

/// Persistent subtle squircle status pill (`Synced` / `N pending` / `Offline` / `Server down` / `N failed`).
class SyncStatusPill extends StatelessWidget {
  const SyncStatusPill({
    super.key,
    required this.kind,
    required this.label,
    required this.semanticHint,
    required this.onTap,
  });

  final SyncBadgeKind kind;
  final String label;
  final String semanticHint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final (icon, fg) = switch (kind) {
      SyncBadgeKind.synced => (Icons.cloud_done_outlined, palette.incomeText),
      SyncBadgeKind.pending => (Icons.sync_rounded, palette.pendingText),
      SyncBadgeKind.syncing => (Icons.sync_rounded, palette.accentText),
      SyncBadgeKind.offline => (Icons.wifi_off_rounded, palette.pendingText),
      SyncBadgeKind.serverUnreachable => (
          Icons.cloud_off_rounded,
          palette.expenseText,
        ),
      SyncBadgeKind.authFailed => (
          Icons.lock_outline_rounded,
          palette.expenseText,
        ),
      SyncBadgeKind.notConfigured => (
          Icons.link_off_rounded,
          palette.textSecondary,
        ),
      SyncBadgeKind.failed => (Icons.error_outline_rounded, palette.expenseText),
    };

    return Semantics(
      container: true,
      button: true,
      label: label,
      hint: semanticHint,
      child: InkWell(
        onTap: onTap,
        customBorder: const RoundedSuperellipseBorder(
          borderRadius: AppRadius.brStadium,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSpacing.minTouchTarget,
            minWidth: AppSpacing.minTouchTarget,
          ),
          child: Center(
            child: GrainSurface(
              borderRadius: AppRadius.brStadium,
              color: palette.bg.withValues(alpha: isDark ? 0.88 : 0.92),
              borderSide: BorderSide(
                color: palette.border.withValues(alpha: 0.65),
                width: AppSpacing.hairlineBorder,
              ),
              grainStrength: isDark ? 0.045 : 0.036,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s12,
                vertical: AppSpacing.s6,
              ),
              child: SmoothSwitcher(
                duration: AppMotion.spatial,
                child: Row(
                  key: ValueKey<(SyncBadgeKind, String)>((kind, label)),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: AppSpacing.iconSm, color: fg),
                    const SizedBox(width: AppSpacing.s6),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: fg,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
