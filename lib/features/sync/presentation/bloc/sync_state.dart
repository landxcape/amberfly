part of 'sync_bloc.dart';

@freezed
sealed class SyncState with _$SyncState {
  const factory SyncState.initial() = SyncInitial;

  const factory SyncState.loading() = SyncLoading;

  const factory SyncState.loaded({
    required SyncStatusEntity status,
    required List<SyncQueueItemEntity> items,
    SyncRunResultEntity? lastResult,
    AppError? actionError,
  }) = SyncLoaded;

  const factory SyncState.error(AppError error) = SyncError;
}
