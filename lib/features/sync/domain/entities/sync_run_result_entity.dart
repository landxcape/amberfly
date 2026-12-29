import 'package:amberfly/core/network/network_info.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_run_result_entity.freezed.dart';

@freezed
sealed class SyncRunResultEntity with _$SyncRunResultEntity {
  const factory SyncRunResultEntity({
    required int pushed,
    required int pulled,
    required int failed,
    required bool wasOffline,
    ServerReachability? reachability,
    int? statusCode,
    String? errorMessage,
  }) = _SyncRunResultEntity;
}
