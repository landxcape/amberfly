import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/domain/repositories/sync_repository.dart';

class GetSyncStatusUseCase {
  const GetSyncStatusUseCase(this._repository);

  final SyncRepository _repository;

  Future<Result<SyncStatusEntity>> call() => _repository.getStatus();
}
