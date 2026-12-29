import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';

class ConnectionLocalModel {
  const ConnectionLocalModel({
    this.serverUrl,
    this.token,
    this.allowInsecureHttp = false,
    this.serverVersion,
    this.apiVersion,
    this.serverConfigJson,
    this.lastProbedAt,
  });

  factory ConnectionLocalModel.fromEntity(
    ConnectionEntity entity, {
    String? token,
    String? serverConfigJson,
  }) {
    return ConnectionLocalModel(
      serverUrl: entity.serverUrl,
      token: token,
      allowInsecureHttp: entity.allowInsecureHttp,
      serverVersion: entity.serverVersion,
      apiVersion: entity.apiVersion,
      serverConfigJson: serverConfigJson,
      lastProbedAt: entity.lastProbedAt,
    );
  }

  final String? serverUrl;
  final String? token;
  final bool allowInsecureHttp;
  final String? serverVersion;
  final String? apiVersion;
  final String? serverConfigJson;
  final DateTime? lastProbedAt;

  bool get hasToken => token != null && token!.trim().isNotEmpty;

  ConnectionEntity toEntity() {
    final url = serverUrl?.trim();
    final hasUrl = url != null && url.isNotEmpty;
    return ConnectionEntity(
      serverUrl: hasUrl ? url : null,
      allowInsecureHttp: allowInsecureHttp,
      isConnected: hasUrl && hasToken,
      hasToken: hasToken,
      serverVersion: serverVersion,
      apiVersion: apiVersion,
      lastProbedAt: lastProbedAt,
    );
  }
}
