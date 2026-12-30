import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/features/settings/presentation/widgets/settings_content.dart';
import 'package:amberfly/features/settings/presentation/widgets/settings_section_card.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_presentation.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:amberfly/shared/widgets/sync_status_pill.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Tab 4 — More: Sync Center (pre-push diff summary), Backups (last backup timestamp
/// from [SettingsEntity]), Categories shortcut, and non-duplicated Settings preferences.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Future<void> _showUpdateAvailableDialog(
    BuildContext context, {
    required String currentVersion,
    required String latestVersion,
    required String releaseUrl,
  }) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('settings.update_available_title'.tr()),
        content: Text(
          'settings.update_available_message'.tr(
            namedArgs: <String, String>{
              'current': currentVersion,
              'latest': latestVersion,
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text('settings.update_later'.tr()),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context
                  .read<SettingsBloc>()
                  .add(SettingsEvent.openExternalUrlRequested(releaseUrl));
            },
            icon: const Icon(Icons.open_in_new_rounded, size: AppSpacing.iconSm),
            label: Text('settings.update_open_download'.tr()),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final topInset = MediaQuery.paddingOf(context).top;
    final categoriesBadgeBg = Color.lerp(
      palette.surface,
      palette.secondary,
      isDark ? 0.22 : 0.16,
    )!;
    final categoriesBadgeFg = AppColors.ensureContrast(
      palette.secondary,
      categoriesBadgeBg,
      lighten: isDark,
    );
    final header = ScrollingPageHeader(title: 'nav.more_tab'.tr());

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocConsumer<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) {
          if (current is! SettingsLoaded) return false;
          if (previous is! SettingsLoaded) {
            return current.feedbackKey != null ||
                current.errorMessage != null ||
                (current.updateInfo?.hasUpdate ?? false);
          }
          return current.feedbackKey != previous.feedbackKey ||
              current.errorMessage != previous.errorMessage ||
              current.updateCheckSeq != previous.updateCheckSeq;
        },
        listener: (context, state) {
          if (state is! SettingsLoaded) return;
          final messenger = ScaffoldMessenger.of(context);
          if (state.errorMessage != null) {
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
            return;
          }
          final update = state.updateInfo;
          if (update != null && update.hasUpdate) {
            _showUpdateAvailableDialog(
              context,
              currentVersion: update.currentVersion,
              latestVersion: update.latestVersion,
              releaseUrl: update.releaseUrl,
            );
            return;
          }
          if (state.feedbackKey != null) {
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.feedbackKey!.tr())));
          }
        },
        buildWhen: (previous, current) {
          if (previous is SettingsLoaded && current is SettingsLoaded) {
            return previous.settings != current.settings ||
                previous.isSaving != current.isSaving ||
                previous.isCheckingUpdate != current.isCheckingUpdate;
          }
          return previous != current;
        },
        builder: (context, state) => switch (state) {
          SettingsInitial() || SettingsLoading() => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: DelayedLoadingView(
                      semanticLabel: 'common.loading'.tr(),
                    ),
                  ),
                ],
              ),
            ),
          SettingsError(:final message) => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: ErrorStateView(
                      title: 'common.error_title'.tr(),
                      message: message,
                      retryLabel: 'common.retry'.tr(),
                      onRetry: () => context.read<SettingsBloc>().add(const SettingsEvent.started()),
                    ),
                  ),
                ],
              ),
            ),
          SettingsLoaded(:final settings, :final isSaving, :final isCheckingUpdate) =>
            AmberflyRefreshHost(
              topInset: topInset,
              onRefresh: () async {
                context.read<SettingsBloc>().add(const SettingsEvent.refreshed());
                context.read<SyncBloc>().add(const SyncEvent.refreshRequested());
              },
              child: Stack(
              children: [
                CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    if (topInset > 0) SliverTopInsetSpacer(topInset),
                    SliverToBoxAdapter(child: header),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenHorizontal,
                        AppSpacing.s12,
                        AppSpacing.screenHorizontal,
                        AppSpacing.floatingDockClearance,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: SettingsContent(
                          settings: settings,
                          isSaving: isSaving,
                          isCheckingUpdate: isCheckingUpdate,
                          includeNavigationSections: false,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          leadingChildren: [
                            _SyncCenterSection(
                              onSyncNow: () =>
                                  context.read<SyncBloc>().add(const SyncEvent.syncRequested()),
                              onFullSync: () =>
                                  context.read<SyncBloc>().add(const SyncEvent.fullSyncRequested()),
                              onOpenQueue: () => context.push(RouteConstants.settingsSyncQueue),
                              onOpenConnection: () =>
                                  context.push(RouteConstants.settingsConnection),
                            ),
                            const SizedBox(height: AppSpacing.s24),
                            SettingsSectionCard(
                              title: 'more.backups_section'.tr(),
                              children: [
                                _MoreActionRow(
                                  icon: Icons.download_outlined,
                                  badgeColor: palette.accentContainer,
                                  iconColor: palette.accentText,
                                  title: 'more.backups_open'.tr(),
                                  subtitle: 'more.last_backup'.tr(
                                    namedArgs: {
                                      'time': settings.lastBackupAt != null
                                          ? DateFormat.yMMMd()
                                              .add_jm()
                                              .format(settings.lastBackupAt!.toLocal())
                                          : 'more.never_backed_up'.tr(),
                                    },
                                  ),
                                  onTap: () async {
                                    await context.push(RouteConstants.settingsBackup);
                                    if (context.mounted) {
                                      context
                                          .read<SettingsBloc>()
                                          .add(const SettingsEvent.refreshed());
                                    }
                                  },
                                ),
                                _MoreActionRow(
                                  icon: Icons.category_outlined,
                                  badgeColor: categoriesBadgeBg,
                                  iconColor: categoriesBadgeFg,
                                  title: 'categories.title'.tr(),
                                  onTap: () => context.push(RouteConstants.categories),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.s24),
                          ],
                          onOpenConnection: () => context.push(RouteConstants.settingsConnection),
                          onOpenSyncQueue: () => context.push(RouteConstants.settingsSyncQueue),
                          onOpenBackup: () async {
                            await context.push(RouteConstants.settingsBackup);
                            if (context.mounted) {
                              context.read<SettingsBloc>().add(const SettingsEvent.refreshed());
                            }
                          },
                          onToggleHideBalances: (v) =>
                              context.read<SettingsBloc>().add(SettingsEvent.hideBalancesToggled(v)),
                          onThemeModeChanged: (mode) =>
                              context.read<SettingsBloc>().add(SettingsEvent.themeModeChanged(mode)),
                          onThemePresetChanged: (presetId) => context
                              .read<SettingsBloc>()
                              .add(SettingsEvent.themePresetChanged(presetId)),
                          onOpenPalette: () async {
                            await context.push(RouteConstants.settingsPalette);
                            if (context.mounted) {
                              context
                                  .read<SettingsBloc>()
                                  .add(const SettingsEvent.refreshed());
                            }
                          },
                          onToggleInsecureHttp: (v) =>
                              context.read<SettingsBloc>().add(SettingsEvent.insecureHttpToggled(v)),
                          onCheckForUpdate: () => context
                              .read<SettingsBloc>()
                              .add(const SettingsEvent.checkForUpdateRequested()),
                        ),
                      ),
                    ),
                  ],
                ),
                if (topInset > 0) StatusBarFadeOverlay(topInset: topInset),
              ],
            ),
            ),
        },
      ),
    );
  }
}

class _SyncCenterSection extends StatelessWidget {
  const _SyncCenterSection({
    required this.onSyncNow,
    required this.onFullSync,
    required this.onOpenQueue,
    required this.onOpenConnection,
  });

  final VoidCallback onSyncNow;
  final VoidCallback onFullSync;
  final VoidCallback onOpenQueue;
  final VoidCallback onOpenConnection;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<SyncBloc, SyncState>(
      buildWhen: (previous, current) {
        if (previous.runtimeType != current.runtimeType) return true;
        if (previous is SyncLoaded && current is SyncLoaded) {
          return previous.status != current.status ||
              previous.lastResult != current.lastResult ||
              previous.actionError != current.actionError;
        }
        return false;
      },
      builder: (context, state) {
        final loaded = state is SyncLoaded ? state : null;
        final status = loaded?.status;
        final pres = status != null
            ? resolveSyncPresentation(
                palette,
                status,
                lastResult: loaded?.lastResult,
                actionError: loaded?.actionError,
              )
            : null;
        final diffText = status != null && status.hasDiff
            ? 'sync.diff_summary'.tr(
                namedArgs: {
                  'creates': '${status.pendingCreates}',
                  'updates': '${status.pendingUpdates}',
                  'deletes': '${status.pendingDeletes}',
                },
              )
            : 'sync.diff_empty'.tr();

        final isDark = Theme.of(context).brightness == Brightness.dark;
        final cardColor = pres?.isError == true
            ? Color.lerp(palette.surface, palette.expenseBg, isDark ? 0.50 : 0.65)!
            : (pres?.kind == SyncBadgeKind.pending ||
                    pres?.kind == SyncBadgeKind.offline ||
                    status?.hasDiff == true)
                ? Color.lerp(palette.surface, palette.pendingBg, isDark ? 0.45 : 0.60)!
                : Color.lerp(
                    palette.surface,
                    palette.accentContainer,
                    isDark ? 0.35 : 0.50,
                  )!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s8),
              child: Semantics(
                header: true,
                child: Text(
                  'more.sync_center'.tr(),
                  style: textTheme.labelMedium?.copyWith(color: palette.textSecondary),
                ),
              ),
            ),
            GrainSurface(
              color: cardColor,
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: ShapeDecoration(
                          color: (pres?.color ?? palette.accentText)
                              .withValues(alpha: 0.14),
                          shape: const RoundedSuperellipseBorder(
                            borderRadius: AppRadius.br12,
                          ),
                        ),
                        child: Icon(
                          pres?.icon ?? Icons.sync_rounded,
                          color: pres?.color ?? palette.accentText,
                          size: AppSpacing.iconSm,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pres?.title ?? 'common.loading'.tr(),
                              style: textTheme.titleMedium?.copyWith(
                                color: pres?.isError == true
                                    ? pres!.color
                                    : palette.textPrimary,
                              ),
                            ),
                            if (pres?.detail != null) ...[
                              const SizedBox(height: AppSpacing.s2),
                              Text(
                                pres!.detail!,
                                style: textTheme.bodySmall?.copyWith(
                                  color: pres.isError
                                      ? pres.color
                                      : palette.textSecondary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                            const SizedBox(height: AppSpacing.s2),
                            Text(
                              status != null
                                  ? formatLastSyncedLabel(status.lastSyncedAt)
                                  : diffText,
                              style: textTheme.bodySmall?.copyWith(
                                color: palette.textSecondary,
                              ),
                            ),
                            if (status != null && status.hasDiff) ...[
                              const SizedBox(height: AppSpacing.s2),
                              Text(
                                diffText,
                                style: textTheme.bodySmall?.copyWith(
                                  color: palette.pendingText,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: status?.isSyncing == true ? null : onSyncNow,
                          icon: const Icon(Icons.sync_rounded, size: AppSpacing.iconSm),
                          label: Text(
                            status?.isSyncing == true
                                ? 'sync.pill_syncing'.tr()
                                : 'sync.sync_all'.tr(),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      OutlinedButton(
                        onPressed: onOpenQueue,
                        child: Text('sync.title'.tr()),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Wrap(
                    spacing: AppSpacing.s8,
                    runSpacing: AppSpacing.s4,
                    children: [
                      TextButton.icon(
                        onPressed: onOpenConnection,
                        icon: const Icon(Icons.dns_outlined, size: AppSpacing.iconSm),
                        label: Text('more.server_health'.tr()),
                      ),
                      TextButton.icon(
                        onPressed: status?.isSyncing == true ? null : onFullSync,
                        icon: const Icon(Icons.sync_lock_rounded, size: AppSpacing.iconSm),
                        label: Text('sync.full_sync'.tr()),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MoreActionRow extends StatelessWidget {
  const _MoreActionRow({
    required this.icon,
    required this.badgeColor,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color badgeColor;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: ShapeDecoration(
                    color: badgeColor,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: AppSpacing.iconSm,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(title, style: textTheme.bodyLarge),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.s2),
                        Text(
                          subtitle!,
                          style: textTheme.bodySmall?.copyWith(
                            color: palette.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
                Icon(
                  Icons.chevron_right_rounded,
                  size: AppSpacing.iconMd,
                  color: palette.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
