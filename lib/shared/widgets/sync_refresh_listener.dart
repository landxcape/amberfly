import 'package:amberfly/shared/widgets/sync_refresh_scope.dart';
import 'package:material_ui/material_ui.dart';

/// Calls [onSynced] whenever `SyncRefreshScope.lastSyncedAt` advances to a new
/// timestamp, replacing repeated `didChangeDependencies` boilerplate across tabs.
class SyncRefreshListener extends StatefulWidget {
  const SyncRefreshListener({
    super.key,
    required this.onSynced,
    required this.child,
  });

  final VoidCallback onSynced;
  final Widget child;

  @override
  State<SyncRefreshListener> createState() => _SyncRefreshListenerState();
}

class _SyncRefreshListenerState extends State<SyncRefreshListener> {
  String? _lastSeenStamp;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final stamp = SyncRefreshScope.lastSyncedAtOf(context);
    if (!_initialized) {
      _initialized = true;
      _lastSeenStamp = stamp;
      return;
    }
    if (stamp != null && stamp != _lastSeenStamp) {
      _lastSeenStamp = stamp;
      widget.onSynced();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
