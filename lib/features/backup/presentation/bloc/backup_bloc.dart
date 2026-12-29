import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:amberfly/features/backup/domain/usecases/commit_csv_import_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/csv_import_config_usecases.dart';
import 'package:amberfly/features/backup/domain/usecases/export_csv_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/export_snapshot_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/get_backup_summary_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/preview_csv_import_usecase.dart';
import 'package:amberfly/features/backup/domain/usecases/restore_snapshot_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_event.dart';
part 'backup_state.dart';
part 'backup_bloc.freezed.dart';

class BackupBloc extends Bloc<BackupEvent, BackupState> {
  BackupBloc(
    this._getSummaryUseCase,
    this._exportCsvUseCase,
    this._exportSnapshotUseCase,
    this._restoreSnapshotUseCase,
    this._previewCsvImportUseCase,
    this._commitCsvImportUseCase, [
    this._getCsvImportConfigUseCase,
    this._saveCsvImportConfigUseCase,
    this._resetCsvImportConfigUseCase,
  ]) : super(const BackupInitial()) {
    on<BackupStarted>(_onStarted);
    on<BackupExportCsvPressed>(_onExportCsv);
    on<BackupExportSnapshotPressed>(_onExportSnapshot);
    on<BackupRestoreSnapshotSubmitted>(_onRestoreSnapshot);
    on<BackupCsvImportPreviewRequested>(_onCsvImportPreviewRequested);
    on<BackupCsvImportConfirmed>(_onCsvImportConfirmed);
    on<BackupCsvImportCancelled>(_onCsvImportCancelled);
    on<BackupCsvConfigSaved>(_onCsvConfigSaved);
    on<BackupCsvConfigReset>(_onCsvConfigReset);
    on<BackupFeedbackCleared>(_onFeedbackCleared);
  }

  final GetBackupSummaryUseCase _getSummaryUseCase;
  final ExportCsvUseCase _exportCsvUseCase;
  final ExportSnapshotUseCase _exportSnapshotUseCase;
  final RestoreSnapshotUseCase _restoreSnapshotUseCase;
  final PreviewCsvImportUseCase _previewCsvImportUseCase;
  final CommitCsvImportUseCase _commitCsvImportUseCase;
  final GetCsvImportConfigUseCase? _getCsvImportConfigUseCase;
  final SaveCsvImportConfigUseCase? _saveCsvImportConfigUseCase;
  final ResetCsvImportConfigUseCase? _resetCsvImportConfigUseCase;

  Future<void> _onStarted(
    BackupStarted event,
    Emitter<BackupState> emit,
  ) async {
    emit(const BackupLoading());
    final result = await _getSummaryUseCase();
    final configResult = _getCsvImportConfigUseCase != null
        ? await _getCsvImportConfigUseCase()
        : null;
    final csvConfig = configResult?.fold((_) => null, (c) => c);
    result.fold(
      (error) => emit(BackupError(error.displayMessage)),
      (summary) => emit(
        BackupLoaded(
          summary: summary,
          csvConfig: csvConfig,
        ),
      ),
    );
  }

  Future<void> _onExportCsv(
    BackupExportCsvPressed event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    if (current is! BackupLoaded || current.activity != BackupActivity.idle) return;

    emit(
      current.copyWith(
        activity: BackupActivity.exportingCsv,
        effect: null,
      ),
    );

    final result = await _exportCsvUseCase();
    result.fold(
      (error) => emit(
        current.copyWith(
          activity: BackupActivity.idle,
          effect: BackupEffect.failed(error.displayMessage),
        ),
      ),
      (path) => emit(
        current.copyWith(
          summary: current.summary.copyWith(lastExportedPath: path),
          activity: BackupActivity.idle,
          effect: const BackupEffect.exportSucceeded(),
        ),
      ),
    );
  }

  Future<void> _onExportSnapshot(
    BackupExportSnapshotPressed event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    if (current is! BackupLoaded || current.activity != BackupActivity.idle) return;

    emit(
      current.copyWith(
        activity: BackupActivity.exportingSnapshot,
        effect: null,
      ),
    );

    final result = await _exportSnapshotUseCase();
    result.fold(
      (error) => emit(
        current.copyWith(
          activity: BackupActivity.idle,
          effect: BackupEffect.failed(error.displayMessage),
        ),
      ),
      (path) => emit(
        current.copyWith(
          summary: current.summary.copyWith(lastExportedPath: path),
          activity: BackupActivity.idle,
          effect: const BackupEffect.exportSucceeded(),
        ),
      ),
    );
  }

  Future<void> _onRestoreSnapshot(
    BackupRestoreSnapshotSubmitted event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    if (current is! BackupLoaded || current.activity != BackupActivity.idle) return;

    emit(
      current.copyWith(
        activity: BackupActivity.restoring,
        effect: null,
      ),
    );

    final restoreResult = await _restoreSnapshotUseCase(event.rawJson);
    await restoreResult.fold(
      (error) async => emit(
        current.copyWith(
          activity: BackupActivity.idle,
          effect: BackupEffect.failed(error.displayMessage),
        ),
      ),
      (restoredCount) async {
        final summaryResult = await _getSummaryUseCase();
        final nextSummary = summaryResult.getOrElse((_) => current.summary);
        emit(
          BackupLoaded(
            summary: nextSummary,
            effect: BackupEffect.restoreSucceeded(restoredCount),
          ),
        );
      },
    );
  }

  Future<void> _onCsvImportPreviewRequested(
    BackupCsvImportPreviewRequested event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    if (current is! BackupLoaded || current.activity != BackupActivity.idle) return;

    emit(
      current.copyWith(
        activity: BackupActivity.previewingCsv,
        pendingCsvRaw: null,
        effect: null,
      ),
    );

    final result = await _previewCsvImportUseCase(event.rawCsv);
    result.fold(
      (error) => emit(
        current.copyWith(
          activity: BackupActivity.idle,
          pendingCsvRaw: null,
          effect: BackupEffect.failed(error.displayMessage),
        ),
      ),
      (preview) => emit(
        current.copyWith(
          activity: BackupActivity.idle,
          pendingCsvRaw: event.rawCsv,
          effect: BackupEffect.csvPreviewReady(preview),
        ),
      ),
    );
  }

  Future<void> _onCsvImportConfirmed(
    BackupCsvImportConfirmed event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    if (current is! BackupLoaded || current.activity != BackupActivity.idle) return;
    final rawCsv = current.pendingCsvRaw;
    if (rawCsv == null || rawCsv.trim().isEmpty) return;

    emit(
      current.copyWith(
        activity: BackupActivity.importingCsv,
        effect: null,
      ),
    );

    final commitResult = await _commitCsvImportUseCase(rawCsv);
    await commitResult.fold(
      (error) async => emit(
        current.copyWith(
          activity: BackupActivity.idle,
          pendingCsvRaw: null,
          effect: BackupEffect.failed(error.displayMessage),
        ),
      ),
      (importResult) async {
        final summaryResult = await _getSummaryUseCase();
        final nextSummary = summaryResult.getOrElse((_) => current.summary);
        emit(
          BackupLoaded(
            summary: nextSummary,
            effect: BackupEffect.csvImported(importResult),
          ),
        );
      },
    );
  }

  void _onCsvImportCancelled(
    BackupCsvImportCancelled event,
    Emitter<BackupState> emit,
  ) {
    final current = state;
    if (current is! BackupLoaded) return;
    emit(
      current.copyWith(
        pendingCsvRaw: null,
        effect: current.effect is BackupCsvPreviewReady ? null : current.effect,
      ),
    );
  }

  Future<void> _onCsvConfigSaved(
    BackupCsvConfigSaved event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    final saveUseCase = _saveCsvImportConfigUseCase;
    if (current is! BackupLoaded || saveUseCase == null) return;

    final result = await saveUseCase(event.config);
    result.fold(
      (error) => emit(
        current.copyWith(effect: BackupEffect.failed(error.displayMessage)),
      ),
      (_) => emit(
        current.copyWith(
          csvConfig: event.config,
          effect: const BackupEffect.csvConfigSaved(),
        ),
      ),
    );
  }

  Future<void> _onCsvConfigReset(
    BackupCsvConfigReset event,
    Emitter<BackupState> emit,
  ) async {
    final current = state;
    final resetUseCase = _resetCsvImportConfigUseCase;
    if (current is! BackupLoaded || resetUseCase == null) return;

    final result = await resetUseCase();
    result.fold(
      (error) => emit(
        current.copyWith(effect: BackupEffect.failed(error.displayMessage)),
      ),
      (_) => emit(
        current.copyWith(
          csvConfig: CsvImportConfig.standardFirefly(),
          effect: const BackupEffect.csvConfigSaved(),
        ),
      ),
    );
  }

  void _onFeedbackCleared(
    BackupFeedbackCleared event,
    Emitter<BackupState> emit,
  ) {
    final current = state;
    if (current is! BackupLoaded) return;
    emit(current.copyWith(effect: null));
  }
}
