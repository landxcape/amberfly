import 'package:freezed_annotation/freezed_annotation.dart';

part 'backup_summary_entity.freezed.dart';

@freezed
sealed class BackupSummaryEntity with _$BackupSummaryEntity {
  const factory BackupSummaryEntity({
    required int transactionCount,
    required int accountCount,
    required int categoryCount,
    required int pendingSyncCount,
    String? lastExportedPath,
  }) = _BackupSummaryEntity;
}
