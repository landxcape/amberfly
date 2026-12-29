import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_queue_item_entity.freezed.dart';

@freezed
sealed class SyncQueueItemEntity with _$SyncQueueItemEntity {
  const factory SyncQueueItemEntity({
    required String id,
    required String entityType,
    required String entityLocalId,
    required String operation,
    required String status,
    required int attempts,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? lastError,
    int? lastStatusCode,
    String? externalId,
    String? remoteId,
    String? transactionJournalId,
    String? summary,
  }) = _SyncQueueItemEntity;
}
