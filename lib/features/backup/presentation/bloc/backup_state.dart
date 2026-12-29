part of 'backup_bloc.dart';

enum BackupActivity {
  idle,
  exportingCsv,
  exportingSnapshot,
  restoring,
  previewingCsv,
  importingCsv,
}

@freezed
sealed class BackupEffect with _$BackupEffect {
  const factory BackupEffect.exportSucceeded() = BackupExportSucceeded;
  const factory BackupEffect.restoreSucceeded(int count) = BackupRestoreSucceeded;
  const factory BackupEffect.csvPreviewReady(CsvImportPreviewEntity preview) = BackupCsvPreviewReady;
  const factory BackupEffect.csvImported(CsvImportResultEntity result) = BackupCsvImported;
  const factory BackupEffect.csvConfigSaved() = BackupCsvConfigSavedEffect;
  const factory BackupEffect.failed(String message) = BackupFailed;
}

@freezed
sealed class BackupState with _$BackupState {
  const factory BackupState.initial() = BackupInitial;
  const factory BackupState.loading() = BackupLoading;
  const factory BackupState.loaded({
    required BackupSummaryEntity summary,
    CsvImportConfig? csvConfig,
    @Default(BackupActivity.idle) BackupActivity activity,
    String? pendingCsvRaw,
    BackupEffect? effect,
  }) = BackupLoaded;
  const factory BackupState.error(String message) = BackupError;
}
