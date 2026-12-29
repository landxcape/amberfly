import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/repositories/sync_repository.dart';

class GetSyncQueueUseCase {
  const GetSyncQueueUseCase(this._repository);

  final SyncRepository _repository;

  Future<Result<List<SyncQueueItemEntity>>> call() => _repository.getQueue();
}
