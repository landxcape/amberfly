import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';

class GetBackupSummaryUseCase {
  const GetBackupSummaryUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<BackupSummaryEntity>> call() => _repository.getSummary();
}
