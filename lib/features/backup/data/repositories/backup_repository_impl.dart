import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/backup/data/data_sources/local_data_sources/backup_local_data_source.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:amberfly/features/backup/domain/repositories/backup_repository.dart';
import 'package:fpdart/fpdart.dart';

class BackupRepositoryImpl implements BackupRepository {
  const BackupRepositoryImpl(this._localDataSource);

  final BackupLocalDataSource _localDataSource;

  @override
  Future<Result<BackupSummaryEntity>> getSummary() =>
      ErrorHandler.guard(_localDataSource.getSummary);

  @override
  Future<Result<String>> exportTransactionsCsv() =>
      ErrorHandler.guard(_localDataSource.exportTransactionsCsv);

  @override
  Future<Result<String>> exportJsonSnapshot() =>
      ErrorHandler.guard(_localDataSource.exportJsonSnapshot);

  @override
  Future<Result<int>> restoreJsonSnapshot(String rawJson) async {
    try {
      BackupLocalDataSourceImpl.validateAndParseSnapshot(rawJson);
    } on FormatException catch (e) {
      return Left(AppError.validation(e.message));
    }

    return ErrorHandler.guard(() => _localDataSource.restoreJsonSnapshot(rawJson));
  }

  @override
  Future<Result<CsvImportPreviewEntity>> previewCsvImport(String rawCsv) async {
    try {
      return Right(await _localDataSource.previewCsvImport(rawCsv));
    } on FormatException catch (e) {
      return Left(AppError.validation(e.message));
    } catch (e) {
      return ErrorHandler.guard(() => Future<CsvImportPreviewEntity>.error(e));
    }
  }

  @override
  Future<Result<CsvImportResultEntity>> commitCsvImport(String rawCsv) async {
    try {
      return Right(await _localDataSource.commitCsvImport(rawCsv));
    } on FormatException catch (e) {
      return Left(AppError.validation(e.message));
    } catch (e) {
      return ErrorHandler.guard(() => Future<CsvImportResultEntity>.error(e));
    }
  }

  @override
  Future<Result<CsvImportConfig>> getCsvImportConfig() =>
      ErrorHandler.guard(_localDataSource.getCsvImportConfig);

  @override
  Future<Result<void>> saveCsvImportConfig(CsvImportConfig config) =>
      ErrorHandler.guard(() => _localDataSource.saveCsvImportConfig(config));

  @override
  Future<Result<void>> resetCsvImportConfig() =>
      ErrorHandler.guard(_localDataSource.resetCsvImportConfig);
}
