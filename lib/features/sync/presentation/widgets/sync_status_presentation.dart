import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/shared/widgets/sync_status_pill.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

typedef SyncPresentation = ({
  SyncBadgeKind kind,
  String shortLabel,
  String title,
  String? detail,
  IconData icon,
  Color color,
  bool isActionable,
  bool isError,
  bool showUpdatePat,
});

/// Single source of truth for displaying device offline vs Firefly III server
/// unavailable vs auth error vs not configured across dot, pill, More, and Queue.
SyncPresentation resolveSyncPresentation(
  AmberflyThemeExtension palette,
  SyncStatusEntity status, {
  SyncRunResultEntity? lastResult,
  AppError? actionError,
}) {
  final effectiveReachability = _effectiveReachability(status, lastResult, actionError);
  final statusCode = lastResult?.statusCode ?? status.lastStatusCode;
  final rawError = lastResult?.errorMessage ?? status.lastServerError ?? actionError?.displayMessage;

  if (status.isSyncing) {
    final label = 'sync.pill_syncing'.tr();
    return (
      kind: SyncBadgeKind.syncing,
      shortLabel: label,
      title: label,
      detail: null,
      icon: Icons.sync_rounded,
      color: palette.accentText,
      isActionable: true,
      isError: false,
      showUpdatePat: false,
    );
  }

  if (effectiveReachability == ServerReachability.notConfigured) {
    final label = 'sync.pill_not_configured'.tr();
    return (
      kind: SyncBadgeKind.notConfigured,
      shortLabel: label,
      title: label,
      detail: 'sync.summary_not_configured'.tr(),
      icon: Icons.link_off_rounded,
      color: palette.textSecondary,
      isActionable: true,
      isError: false,
      showUpdatePat: false,
    );
  }

  if (effectiveReachability == ServerReachability.authFailed) {
    final label = 'sync.pill_auth_failed'.tr();
    return (
      kind: SyncBadgeKind.authFailed,
      shortLabel: label,
      title: label,
      detail: statusCode != null
          ? '${'sync.server_code'.tr(namedArgs: {'code': '$statusCode'})} · ${'sync.summary_auth_failed'.tr()}'
          : 'sync.summary_auth_failed'.tr(),
      icon: Icons.lock_outline_rounded,
      color: palette.expenseText,
      isActionable: true,
      isError: true,
      showUpdatePat: true,
    );
  }

  if (status.failedCount > 0) {
    final label = 'sync.pill_failed'.tr(namedArgs: {'count': '${status.failedCount}'});
    return (
      kind: SyncBadgeKind.failed,
      shortLabel: label,
      title: label,
      detail: null,
      icon: Icons.error_outline_rounded,
      color: palette.expenseText,
      isActionable: true,
      isError: true,
      showUpdatePat: actionError is UnauthorizedError,
    );
  }

  if (effectiveReachability == ServerReachability.offline) {
    final label = 'sync.pill_offline'.tr();
    return (
      kind: SyncBadgeKind.offline,
      shortLabel: label,
      title: label,
      detail: 'sync.summary_offline'.tr(),
      icon: Icons.wifi_off_rounded,
      color: palette.pendingText,
      isActionable: true,
      isError: false,
      showUpdatePat: false,
    );
  }

  if (effectiveReachability == ServerReachability.serverUnreachable) {
    final shortLabel = 'sync.pill_server_unavailable'.tr();
    final title = 'sync.status_server_unavailable'.tr();
    final detail = statusCode != null
        ? 'sync.server_code'.tr(namedArgs: {'code': '$statusCode'})
        : (rawError != null && rawError.trim().isNotEmpty ? rawError.trim() : null);
    return (
      kind: SyncBadgeKind.serverUnreachable,
      shortLabel: shortLabel,
      title: title,
      detail: detail,
      icon: Icons.cloud_off_rounded,
      color: palette.expenseText,
      isActionable: true,
      isError: true,
      showUpdatePat: false,
    );
  }

  if (status.pendingCount > 0) {
    final label = 'sync.pill_pending'.tr(namedArgs: {'count': '${status.pendingCount}'});
    return (
      kind: SyncBadgeKind.pending,
      shortLabel: label,
      title: label,
      detail: null,
      icon: Icons.sync_rounded,
      color: palette.pendingText,
      isActionable: true,
      isError: false,
      showUpdatePat: false,
    );
  }

  final synced = 'sync.pill_synced'.tr();
  return (
    kind: SyncBadgeKind.synced,
    shortLabel: synced,
    title: synced,
    detail: null,
    icon: Icons.cloud_done_outlined,
    color: palette.incomeText,
    isActionable: false,
    isError: false,
    showUpdatePat: false,
  );
}

ServerReachability _effectiveReachability(
  SyncStatusEntity status,
  SyncRunResultEntity? lastResult,
  AppError? actionError,
) {
  if (actionError is UnauthorizedError) {
    return ServerReachability.authFailed;
  }
  if (status.reachability != ServerReachability.unknown &&
      status.reachability != ServerReachability.reachable) {
    return status.reachability;
  }
  final resultReachability = lastResult?.reachability;
  if (resultReachability != null && resultReachability != ServerReachability.unknown) {
    return resultReachability;
  }
  if (lastResult?.wasOffline == true) {
    return status.isOnline
        ? ServerReachability.serverUnreachable
        : ServerReachability.offline;
  }
  if (status.reachability == ServerReachability.unknown && !status.isOnline) {
    return ServerReachability.offline;
  }
  return status.reachability;
}

String formatLastSyncedLabel(DateTime? lastSyncedAt) {
  if (lastSyncedAt == null) return 'sync.never_synced'.tr();
  final formatted = DateFormat.yMMMd().add_jm().format(lastSyncedAt.toLocal());
  return 'sync.last_synced'.tr(namedArgs: {'time': formatted});
}
