import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/repositories/sync_repository.dart';

class RunSyncUseCase {
  const RunSyncUseCase(this._repository);

  final SyncRepository _repository;

  Future<Result<SyncRunResultEntity>> call({bool full = false}) => _repository.runSync(full: full);
}
