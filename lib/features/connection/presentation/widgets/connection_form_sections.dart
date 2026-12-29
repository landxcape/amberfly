import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_presentation.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/sync_status_pill.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class ConnectionFieldLabel extends StatelessWidget {
  const ConnectionFieldLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Text(
      label,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: palette.textPrimary,
          ),
    );
  }
}

class ConnectionStatusBadge extends StatelessWidget {
  const ConnectionStatusBadge({
    super.key,
    required this.connection,
    required this.isLoading,
    required this.isOffline,
    this.syncPresentation,
  });

  final ConnectionEntity connection;
  final bool isLoading;
  final bool isOffline;
  final SyncPresentation? syncPresentation;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final Color bg;
    final Color fg;
    final IconData icon;
    final String label;

    final pres = syncPresentation;
    final liveUnreachable = pres != null &&
        (pres.kind == SyncBadgeKind.offline ||
            pres.kind == SyncBadgeKind.serverUnreachable ||
            pres.kind == SyncBadgeKind.authFailed ||
            pres.kind == SyncBadgeKind.notConfigured);

    if (isLoading) {
      bg = palette.raisedSurface;
      fg = palette.textSecondary;
      icon = Icons.sync_rounded;
      label = 'common.loading'.tr();
    } else if (isOffline) {
      bg = palette.pendingBg;
      fg = palette.pendingText;
      icon = Icons.cloud_off_rounded;
      label = 'sync.status_server_unavailable'.tr();
    } else if (connection.isConnected && pres != null && pres.kind == SyncBadgeKind.syncing) {
      bg = palette.accentContainer;
      fg = palette.accentText;
      icon = pres.icon;
      label = pres.title;
    } else if (connection.isConnected && liveUnreachable) {
      bg = pres.isError ? palette.expenseBg : palette.pendingBg;
      fg = pres.color;
      icon = pres.icon;
      label = pres.detail != null && pres.detail!.isNotEmpty
          ? '${pres.title} · ${pres.detail}'
          : pres.title;
    } else if (connection.isConnected) {
      bg = palette.incomeBg;
      fg = palette.incomeText;
      icon = Icons.check_circle_outline_rounded;
      final version = connection.serverVersion;
      label = version != null && version.isNotEmpty
          ? '${'connection.connected_status'.tr()} · ${'connection.server_version'.tr(namedArgs: {'version': version})}'
          : 'connection.connected_status'.tr();
    } else {
      bg = palette.raisedSurface;
      fg = palette.textSecondary;
      icon = Icons.cloud_queue_rounded;
      label = 'connection.disconnected_status'.tr();
    }

    return Semantics(
      liveRegion: true,
      label: label,
      child: Align(
        alignment: Alignment.centerLeft,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: bg,
            shape: RoundedSuperellipseBorder(
              borderRadius: AppRadius.brStadium,
              side: BorderSide(
                color: fg.withValues(alpha: 0.28),
                width: AppSpacing.hairlineBorder,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: AppSpacing.iconSm, color: fg),
                const SizedBox(width: AppSpacing.s8),
                Flexible(
                  child: Text(
                    label,
                    style: textTheme.labelLarge?.copyWith(color: fg),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ConnectionInsecureWarningBanner extends StatelessWidget {
  const ConnectionInsecureWarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final fg = palette.pendingText;
    return Semantics(
      liveRegion: true,
      child: GrainSurface(
        borderRadius: AppRadius.br12,
        color: palette.pendingBg,
        borderSide: BorderSide(
          color: fg.withValues(alpha: 0.4),
          width: AppSpacing.hairlineBorder,
        ),
        grainStrength: 0.036,
        padding: const EdgeInsets.all(AppSpacing.s12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_rounded, size: AppSpacing.iconSm, color: fg),
            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: Text(
                'connection.insecure_http_warning'.tr(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: fg),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConnectionTailscaleTipCard extends StatelessWidget {
  const ConnectionTailscaleTipCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return GrainSurface(
      borderRadius: AppRadius.br12,
      color: Theme.of(context).colorScheme.primaryContainer,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      grainStrength: 0.036,
      padding: const EdgeInsets.all(AppSpacing.s12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.shield_outlined,
            size: AppSpacing.iconSm,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: AppSpacing.s8),
          Expanded(
            child: Text(
              'connection.tailscale_note'.tr(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class ConnectionErrorBanner extends StatelessWidget {
  const ConnectionErrorBanner({
    super.key,
    required this.error,
    required this.onRetry,
    required this.onDismiss,
  });

  final AppError error;
  final VoidCallback onRetry;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final fg = palette.expenseText;
    return Semantics(
      liveRegion: true,
      child: GrainSurface(
        borderRadius: AppRadius.br12,
        color: palette.expenseBg,
        borderSide: BorderSide(
          color: fg.withValues(alpha: 0.4),
          width: AppSpacing.hairlineBorder,
        ),
        grainStrength: 0.036,
        padding: const EdgeInsets.all(AppSpacing.s12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline_rounded, size: AppSpacing.iconSm, color: fg),
                const SizedBox(width: AppSpacing.s8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'common.error_title'.tr(),
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(color: fg),
                      ),
                      const SizedBox(height: AppSpacing.s4),
                      Text(
                        error.displayMessage,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: fg),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'common.close'.tr(),
                  icon: Icon(Icons.close_rounded, size: AppSpacing.iconSm, color: fg),
                  onPressed: onDismiss,
                  constraints: const BoxConstraints(
                    minWidth: AppSpacing.minTouchTarget,
                    minHeight: AppSpacing.minTouchTarget,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onRetry,
                icon: Icon(Icons.refresh_rounded, size: AppSpacing.iconSm, color: fg),
                label: Text(
                  'common.retry'.tr(),
                  style: TextStyle(color: fg),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
