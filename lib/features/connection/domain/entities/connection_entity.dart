import 'package:freezed_annotation/freezed_annotation.dart';

part 'connection_entity.freezed.dart';

@freezed
sealed class ConnectionEntity with _$ConnectionEntity {
  const factory ConnectionEntity({
    String? serverUrl,
    @Default(false) bool allowInsecureHttp,
    @Default(false) bool isConnected,
    @Default(false) bool hasToken,
    String? serverVersion,
    String? apiVersion,
    DateTime? lastProbedAt,
  }) = _ConnectionEntity;
}
