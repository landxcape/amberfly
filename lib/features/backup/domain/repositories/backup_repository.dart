import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';

abstract interface class BackupRepository {
  Future<Result<BackupSummaryEntity>> getSummary();
  Future<Result<String>> exportTransactionsCsv();
  Future<Result<String>> exportJsonSnapshot();
  Future<Result<int>> restoreJsonSnapshot(String rawJson);
  Future<Result<CsvImportPreviewEntity>> previewCsvImport(String rawCsv);
  Future<Result<CsvImportResultEntity>> commitCsvImport(String rawCsv);
  Future<Result<CsvImportConfig>> getCsvImportConfig();
  Future<Result<void>> saveCsvImportConfig(CsvImportConfig config);
  Future<Result<void>> resetCsvImportConfig();
}
