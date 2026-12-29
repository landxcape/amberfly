import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';

class RestoreSnapshotUseCase {
  const RestoreSnapshotUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<int>> call(String rawJson) => _repository.restoreJsonSnapshot(rawJson);
}
