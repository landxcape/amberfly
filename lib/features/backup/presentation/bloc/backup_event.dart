part of 'backup_bloc.dart';

@freezed
sealed class BackupEvent with _$BackupEvent {
  const factory BackupEvent.started() = BackupStarted;
  const factory BackupEvent.exportCsvPressed() = BackupExportCsvPressed;
  const factory BackupEvent.exportSnapshotPressed() = BackupExportSnapshotPressed;
  const factory BackupEvent.restoreSnapshotSubmitted(String rawJson) = BackupRestoreSnapshotSubmitted;
  const factory BackupEvent.csvImportPreviewRequested(String rawCsv) = BackupCsvImportPreviewRequested;
  const factory BackupEvent.csvImportConfirmed() = BackupCsvImportConfirmed;
  const factory BackupEvent.csvImportCancelled() = BackupCsvImportCancelled;
  const factory BackupEvent.csvConfigSaved(CsvImportConfig config) = BackupCsvConfigSaved;
  const factory BackupEvent.csvConfigReset() = BackupCsvConfigReset;
  const factory BackupEvent.feedbackCleared() = BackupFeedbackCleared;
}
