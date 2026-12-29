import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';

class ConnectionResponseModel {
  const ConnectionResponseModel({
    this.serverVersion,
    this.apiVersion,
    this.serverConfigJson,
    this.probedAt,
  });

  factory ConnectionResponseModel.fromAboutJson(
    Map<String, dynamic> json, {
    String? serverConfigJson,
    DateTime? probedAt,
  }) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : json;
    final rawVersion = map['version'];
    final rawApiVersion = map['api_version'];

    return ConnectionResponseModel(
      serverVersion: rawVersion is String && rawVersion.isNotEmpty ? rawVersion : null,
      apiVersion: rawApiVersion is String && rawApiVersion.isNotEmpty ? rawApiVersion : null,
      serverConfigJson: serverConfigJson,
      probedAt: probedAt ?? DateTime.now(),
    );
  }

  final String? serverVersion;
  final String? apiVersion;
  final String? serverConfigJson;
  final DateTime? probedAt;

  ConnectionEntity toEntity({
    required String serverUrl,
    required bool allowInsecureHttp,
    required bool hasToken,
  }) {
    return ConnectionEntity(
      serverUrl: serverUrl,
      allowInsecureHttp: allowInsecureHttp,
      isConnected: hasToken && serverUrl.isNotEmpty,
      hasToken: hasToken,
      serverVersion: serverVersion,
      apiVersion: apiVersion,
      lastProbedAt: probedAt,
    );
  }
}
