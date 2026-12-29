import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';

class CommitCsvImportUseCase {
  const CommitCsvImportUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<CsvImportResultEntity>> call(String rawCsv) =>
      _repository.commitCsvImport(rawCsv);
}
