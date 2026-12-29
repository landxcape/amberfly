import 'package:material_ui/material_ui.dart';

/// App-wide sync refresh scope backed by Drift `app_settings.last_synced_at`.
/// Tabs watch [lastSyncedAt] to reload cached SQLite data automatically after
/// any background, launch, resume, or manual sync completes, and call
/// [requestSync] to trigger an on-demand sync safely even if unconfigured.
class SyncRefreshScope extends InheritedWidget {
  const SyncRefreshScope({
    super.key,
    required this.lastSyncedAt,
    required this.requestSync,
    required super.child,
  });

  final String? lastSyncedAt;
  final VoidCallback requestSync;

  static SyncRefreshScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<SyncRefreshScope>();
  }

  static String? lastSyncedAtOf(BuildContext context) {
    return maybeOf(context)?.lastSyncedAt;
  }

  static void requestSyncOf(BuildContext context) {
    maybeOf(context)?.requestSync();
  }

  @override
  bool updateShouldNotify(SyncRefreshScope oldWidget) {
    return lastSyncedAt != oldWidget.lastSyncedAt;
  }
}
