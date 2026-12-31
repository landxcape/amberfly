import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_presentation.dart';
import 'package:amberfly/shared/widgets/buttons/primary_button.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:amberfly/shared/widgets/sync_status_pill.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SyncQueueContent extends StatelessWidget {
  const SyncQueueContent({
    super.key,
    required this.status,
    required this.items,
    required this.onSyncNow,
    this.onFullSync,
    required this.onRetryItem,
    required this.onDiscardItem,
    this.onAcceptServer,
    this.lastResult,
    this.actionError,
    this.bottomPadding = AppSpacing.floatingDockClearance,
    this.shrinkWrap = false,
  });

  final SyncStatusEntity status;
  final List<SyncQueueItemEntity> items;
  final SyncRunResultEntity? lastResult;
  final AppError? actionError;
  final VoidCallback onSyncNow;
  final VoidCallback? onFullSync;
  final ValueChanged<String> onRetryItem;
  final ValueChanged<String> onDiscardItem;
  final ValueChanged<String>? onAcceptServer;
  final double bottomPadding;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final summaryHeader = _SummaryHeader(
      status: status,
      lastResult: lastResult,
      actionError: actionError,
      onSyncNow: onSyncNow,
      onFullSync: onFullSync,
    );
    final emptyView = Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: EmptyStateView(
        icon: Icons.cloud_done_rounded,
        title: 'sync.empty_title'.tr(),
        message: 'sync.empty_message'.tr(),
      ),
    );
    final diagnosticsHeader = Text(
      'sync.diagnostics'.tr(),
      style: textTheme.labelMedium?.copyWith(
        color: palette.textSecondary,
      ),
    );
    Widget separatorBuilder(BuildContext _, int _) => Divider(
          color: palette.border.withValues(alpha: 0.45),
          height: AppSpacing.s24,
          thickness: AppSpacing.hairlineBorder,
        );
    Widget itemBuilder(BuildContext context, int index) {
      final item = items[index];
      return _SyncQueueItemRow(
        item: item,
        isSyncing: status.isSyncing,
        onRetry: () => onRetryItem(item.id),
        onDiscard: () => _confirmDiscard(context, item.id),
        onAcceptServer: onAcceptServer != null
            ? () => onAcceptServer!(item.id)
            : null,
      );
    }

    if (!shrinkWrap) {
      return CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal,
              AppSpacing.s12,
              AppSpacing.screenHorizontal,
              AppSpacing.s12,
            ),
            sliver: SliverToBoxAdapter(child: summaryHeader),
          ),
          if (items.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: emptyView,
            )
          else ...[
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
                vertical: AppSpacing.s4,
              ),
              sliver: SliverToBoxAdapter(child: diagnosticsHeader),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.s8,
                AppSpacing.screenHorizontal,
                bottomPadding,
              ),
              sliver: SliverList.separated(
                itemCount: items.length,
                separatorBuilder: separatorBuilder,
                itemBuilder: itemBuilder,
              ),
            ),
          ],
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenHorizontal,
            AppSpacing.s12,
            AppSpacing.screenHorizontal,
            AppSpacing.s12,
          ),
          child: summaryHeader,
        ),
        if (items.isEmpty)
          Flexible(
            fit: FlexFit.loose,
            child: emptyView,
          )
        else ...[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
              vertical: AppSpacing.s4,
            ),
            child: diagnosticsHeader,
          ),
          Flexible(
            fit: FlexFit.loose,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.s8,
                AppSpacing.screenHorizontal,
                bottomPadding,
              ),
              itemCount: items.length,
              separatorBuilder: separatorBuilder,
              itemBuilder: itemBuilder,
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _confirmDiscard(BuildContext context, String itemId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('sync.discard_confirm_title'.tr()),
        content: Text('sync.discard_confirm_message'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('common.cancel'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text('sync.discard_item'.tr()),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      onDiscardItem(itemId);
    }
  }
}

class _SummaryHeader extends StatelessWidget {
  const _SummaryHeader({
    required this.status,
    required this.onSyncNow,
    this.onFullSync,
    this.lastResult,
    this.actionError,
  });

  final SyncStatusEntity status;
  final SyncRunResultEntity? lastResult;
  final AppError? actionError;
  final VoidCallback onSyncNow;
  final VoidCallback? onFullSync;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final pres = resolveSyncPresentation(
      palette,
      status,
      lastResult: lastResult,
      actionError: actionError,
    );
    final banner = _resolveBannerMessage(pres);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = pres.isError
        ? Color.lerp(palette.surface, palette.expenseBg, isDark ? 0.50 : 0.65)!
        : (pres.kind == SyncBadgeKind.pending ||
                pres.kind == SyncBadgeKind.offline ||
                status.hasDiff)
            ? Color.lerp(palette.surface, palette.pendingBg, isDark ? 0.45 : 0.60)!
            : Color.lerp(
                palette.surface,
                palette.accentContainer,
                isDark ? 0.35 : 0.50,
              )!;

    return GrainSurface(
      borderRadius: AppRadius.br20,
      color: cardColor,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      grainStrength: 0.045,
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                pres.icon,
                size: AppSpacing.iconMd,
                color: pres.color,
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pres.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: pres.isError ? pres.color : palette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      formatLastSyncedLabel(status.lastSyncedAt),
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      '${'sync.pill_pending'.tr(namedArgs: {'count': '${status.pendingCount}'})} · '
                      '${'sync.pill_failed'.tr(namedArgs: {'count': '${status.failedCount}'})}',
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.textSecondary,
                      ),
                    ),
                    if (status.hasDiff) ...[
                      const SizedBox(height: AppSpacing.s4),
                      Text(
                        'sync.diff_summary'.tr(
                          namedArgs: {
                            'creates': '${status.pendingCreates}',
                            'updates': '${status.pendingUpdates}',
                            'deletes': '${status.pendingDeletes}',
                          },
                        ),
                        style: textTheme.labelSmall?.copyWith(
                          color: palette.pendingText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (banner != null) ...[
            const SizedBox(height: AppSpacing.s12),
            AnimatedSize(
              duration: AppMotion.durationFor(context, AppMotion.standard),
              curve: AppMotion.curve,
              child: DecoratedBox(
                decoration: ShapeDecoration(
                  color: banner.isError ? palette.expenseBg : palette.pendingBg,
                  shape: const RoundedSuperellipseBorder(
                    borderRadius: AppRadius.br12,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s12,
                    vertical: AppSpacing.s8,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        banner.isError ? Icons.error_outline_rounded : Icons.info_outline_rounded,
                        size: AppSpacing.iconSm,
                        color: banner.isError ? palette.expenseText : palette.pendingText,
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(
                        child: Text(
                          banner.text,
                          style: textTheme.bodySmall?.copyWith(
                            color: banner.isError ? palette.expenseText : palette.textPrimary,
                          ),
                        ),
                      ),
                      if (pres.showUpdatePat)
                        TextButton(
                          onPressed: () => context.push(RouteConstants.settingsConnection),
                          child: Text('sync.update_pat'.tr()),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.s12),
          Semantics(
            button: true,
            label: 'sync.sync_all'.tr(),
            child: PrimaryButton(
              label: 'sync.sync_all'.tr(),
              icon: Icons.sync_rounded,
              isLoading: status.isSyncing,
              onPressed: status.isSyncing ? null : onSyncNow,
            ),
          ),
          if (onFullSync != null) ...[
            const SizedBox(height: AppSpacing.s4),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: status.isSyncing ? null : onFullSync,
                icon: const Icon(Icons.sync_lock_rounded, size: AppSpacing.iconSm),
                label: Text('sync.full_sync'.tr()),
              ),
            ),
          ],
        ],
      ),
    );
  }

  ({String text, bool isError})? _resolveBannerMessage(SyncPresentation pres) {
    if (actionError != null) {
      return (text: actionError!.displayMessage, isError: true);
    }
    if (pres.showUpdatePat) {
      return (text: pres.detail ?? 'sync.summary_auth_failed'.tr(), isError: true);
    }
    final result = lastResult;
    final reachability = result?.reachability ?? status.reachability;
    if (reachability == ServerReachability.notConfigured) {
      return (text: 'sync.summary_not_configured'.tr(), isError: false);
    }
    if (reachability == ServerReachability.offline) {
      return (text: 'sync.summary_offline'.tr(), isError: false);
    }
    if (reachability == ServerReachability.serverUnreachable) {
      final base = 'sync.summary_server_unavailable'.tr();
      final detail = pres.detail;
      return (
        text: detail != null && detail.isNotEmpty ? '$base ($detail)' : base,
        isError: true,
      );
    }
    if (result == null) return null;
    if (result.wasOffline) {
      return (text: 'sync.summary_offline'.tr(), isError: false);
    }
    if (result.failed > 0) {
      return (
        text: 'sync.summary_partial'.tr(
          namedArgs: {
            'pushed': '${result.pushed}',
            'failed': '${result.failed}',
          },
        ),
        isError: true,
      );
    }
    return (
      text: 'sync.summary_success'.tr(
        namedArgs: {
          'pushed': '${result.pushed}',
          'pulled': '${result.pulled}',
        },
      ),
      isError: false,
    );
  }
}

class _SyncQueueItemRow extends StatelessWidget {
  const _SyncQueueItemRow({
    required this.item,
    required this.isSyncing,
    required this.onRetry,
    required this.onDiscard,
    this.onAcceptServer,
  });

  final SyncQueueItemEntity item;
  final bool isSyncing;
  final VoidCallback onRetry;
  final VoidCallback onDiscard;
  final VoidCallback? onAcceptServer;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final (statusLabel, statusIcon, statusColor) = switch (item.status) {
      SyncQueueStatus.pending => (
          'sync.status_pending'.tr(),
          Icons.schedule_rounded,
          palette.pendingText,
        ),
      SyncQueueStatus.inProgress => (
          'sync.status_in_progress'.tr(),
          Icons.sync_rounded,
          palette.accentText,
        ),
      SyncQueueStatus.failed => (
          'sync.status_failed'.tr(),
          Icons.error_outline_rounded,
          palette.expenseText,
        ),
      _ => (
          'sync.status_completed'.tr(),
          Icons.check_circle_outline_rounded,
          palette.incomeText,
        ),
    };

    final opLabel = switch (item.operation) {
      SyncStates.pendingCreate => 'sync.op_create'.tr(),
      SyncStates.pendingUpdate => 'sync.op_update'.tr(),
      SyncStates.pendingDelete => 'sync.op_delete'.tr(),
      _ => item.operation,
    };

    final canAct = item.status == SyncQueueStatus.pending || item.status == SyncQueueStatus.failed;
    final canAcceptServer = onAcceptServer != null &&
        item.status == SyncQueueStatus.failed &&
        item.entityType == SyncEntityTypes.transaction &&
        item.remoteId != null &&
        item.remoteId!.trim().isNotEmpty;
    final errorText = item.lastError != null
        ? (item.lastStatusCode != null ? 'HTTP ${item.lastStatusCode} · ${item.lastError}' : item.lastError!)
        : null;

    return Semantics(
      container: true,
      label: '$opLabel ${item.entityType}, $statusLabel',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.summary?.isNotEmpty == true ? item.summary! : '$opLabel · ${item.entityType}',
                      style: textTheme.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      '$opLabel · ${item.entityType} · ${'sync.attempts'.tr(namedArgs: {'count': '${item.attempts}'})}',
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Flexible(
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: palette.raisedSurface,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.brStadium,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s12,
                      vertical: AppSpacing.s4,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: AppSpacing.iconXs, color: statusColor),
                        const SizedBox(width: AppSpacing.s4),
                        Flexible(
                          child: Text(
                            statusLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelSmall?.copyWith(color: statusColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s8),
          SizedBox(
            width: double.infinity,
            child: GrainSurface(
              borderRadius: AppRadius.br12,
              color: palette.raisedSurface,
              borderSide: BorderSide(
                color: palette.border.withValues(alpha: 0.45),
                width: AppSpacing.hairlineBorder,
              ),
              grainStrength: 0.036,
              padding: const EdgeInsets.all(AppSpacing.s12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.externalId != null && item.externalId!.isNotEmpty)
                    _DiagnosticLine(label: 'sync.external_id'.tr(), value: item.externalId!),
                  if (item.remoteId != null && item.remoteId!.isNotEmpty)
                    _DiagnosticLine(label: 'sync.remote_id'.tr(), value: item.remoteId!),
                  if (item.transactionJournalId != null && item.transactionJournalId!.isNotEmpty)
                    _DiagnosticLine(label: 'sync.journal_id'.tr(), value: item.transactionJournalId!),
                  if (errorText != null && errorText.isNotEmpty)
                    _DiagnosticLine(
                      label: 'sync.last_error'.tr(),
                      value: errorText,
                      valueColor: palette.expenseText,
                    ),
                ],
              ),
            ),
          ),
          if (canAct) ...[
            const SizedBox(height: AppSpacing.s8),
            Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s8,
              children: [
                OutlinedButton.icon(
                  onPressed: isSyncing ? null : onRetry,
                  icon: const Icon(Icons.refresh_rounded, size: AppSpacing.iconSm),
                  label: Text('sync.retry_item'.tr()),
                ),
                if (canAcceptServer)
                  OutlinedButton.icon(
                    onPressed: isSyncing ? null : onAcceptServer,
                    icon: const Icon(Icons.cloud_download_outlined, size: AppSpacing.iconSm),
                    label: Text('sync.accept_server'.tr()),
                  ),
                TextButton.icon(
                  onPressed: isSyncing ? null : onDiscard,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: AppSpacing.iconSm,
                    color: palette.expenseText,
                  ),
                  label: Text(
                    'sync.discard_item'.tr(),
                    style: textTheme.labelLarge?.copyWith(color: palette.expenseText),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _DiagnosticLine extends StatelessWidget {
  const _DiagnosticLine({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96.0,
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: palette.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: textTheme.bodySmall?.copyWith(
                color: valueColor ?? palette.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
