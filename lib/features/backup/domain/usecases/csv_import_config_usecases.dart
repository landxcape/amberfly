import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';

class GetCsvImportConfigUseCase {
  const GetCsvImportConfigUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<CsvImportConfig>> call() => _repository.getCsvImportConfig();
}

class SaveCsvImportConfigUseCase {
  const SaveCsvImportConfigUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<void>> call(CsvImportConfig config) =>
      _repository.saveCsvImportConfig(config);
}

class ResetCsvImportConfigUseCase {
  const ResetCsvImportConfigUseCase(this._repository);

  final BackupRepository _repository;

  Future<Result<void>> call() => _repository.resetCsvImportConfig();
}
