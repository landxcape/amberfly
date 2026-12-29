import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/sync/domain/repositories/sync_repository.dart';

class AcceptServerConflictUseCase {
  const AcceptServerConflictUseCase(this._repository);

  final SyncRepository _repository;

  Future<VoidResult> call(String queueItemId) =>
      _repository.resolveConflictAcceptServer(queueItemId);
}
