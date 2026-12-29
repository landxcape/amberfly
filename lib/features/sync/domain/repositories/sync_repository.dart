import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';

abstract interface class SyncRepository {
  Future<Result<SyncStatusEntity>> getStatus();

  Future<Result<List<SyncQueueItemEntity>>> getQueue();

  Future<Result<SyncRunResultEntity>> runSync({bool full = false});

  Future<VoidResult> retryQueueItem(String queueItemId);

  Future<VoidResult> discardQueueItem(String queueItemId);

  Future<VoidResult> resolveConflictAcceptServer(String queueItemId);
}
