import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';

class ExportSnapshotUseCase {
  const ExportSnapshotUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<String>> call() => _repository.exportJsonSnapshot();
}
