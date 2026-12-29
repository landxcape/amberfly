part of 'sync_bloc.dart';

@freezed
sealed class SyncEvent with _$SyncEvent {
  const factory SyncEvent.loadRequested() = SyncLoadRequested;

  const factory SyncEvent.refreshRequested() = SyncRefreshRequested;

  const factory SyncEvent.syncRequested() = SyncNowRequested;
  const factory SyncEvent.fullSyncRequested() = SyncFullNowRequested;

  const factory SyncEvent.retryItemRequested(String itemId) = SyncRetryItemRequested;

  const factory SyncEvent.discardItemRequested(String itemId) = SyncDiscardItemRequested;

  const factory SyncEvent.acceptServerRequested(String itemId) = SyncAcceptServerRequested;
}
