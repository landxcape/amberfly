import 'package:amberfly/core/network/network_info.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_status_entity.freezed.dart';

@freezed
sealed class SyncStatusEntity with _$SyncStatusEntity {
  const factory SyncStatusEntity({
    required bool isOnline,
    required bool isSyncing,
    required int pendingCount,
    required int failedCount,
    @Default(0) int pendingCreates,
    @Default(0) int pendingUpdates,
    @Default(0) int pendingDeletes,
    @Default(ServerReachability.unknown) ServerReachability reachability,
    int? lastStatusCode,
    String? lastServerError,
    DateTime? lastCheckedAt,
    DateTime? lastSyncedAt,
    String? lastSummary,
  }) = _SyncStatusEntity;

  const SyncStatusEntity._();

  bool get hasDiff => pendingCreates > 0 || pendingUpdates > 0 || pendingDeletes > 0;
}
