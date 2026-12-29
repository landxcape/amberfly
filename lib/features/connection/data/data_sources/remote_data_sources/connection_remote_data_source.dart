import 'dart:convert';

import 'package:amberfly/core/config/app_config.dart';
import 'package:amberfly/core/network/firefly_api_service.dart';
import 'package:amberfly/core/network/interceptors/auth_interceptor.dart';
import 'package:amberfly/features/connection/data/models/requests/connection_request_model.dart';
import 'package:amberfly/features/connection/data/models/responses/connection_response_model.dart';
import 'package:dio/dio.dart';

abstract interface class ConnectionRemoteDataSource {
  Future<ConnectionResponseModel> probeConnection(ConnectionRequestModel request);
}

class ConnectionRemoteDataSourceImpl implements ConnectionRemoteDataSource {
  const ConnectionRemoteDataSourceImpl(this._apiService);

  final FireflyApiService _apiService;

  @override
  Future<ConnectionResponseModel> probeConnection(ConnectionRequestModel request) async {
    final options = Options(
      sendTimeout: AppConfig.probeTimeout,
      receiveTimeout: AppConfig.probeTimeout,
      extra: <String, dynamic>{
        RequestOverrides.baseUrl: request.serverUrl,
        RequestOverrides.token: request.token,
        RequestOverrides.allowInsecureHttp: request.allowInsecureHttp,
      },
    );

    final aboutJson = asJsonMap(await _apiService.getAbout(options: options));

    String? configJson;
    try {
      final configResponse = await _apiService.getConfiguration(options: options);
      final rawConfig = configResponse.data;
      if (rawConfig != null) {
        configJson = rawConfig is String ? rawConfig : jsonEncode(rawConfig);
      }
    } catch (_) {
      // Best-effort configuration fetch; /about succeeded so probe still succeeds.
    }

    return ConnectionResponseModel.fromAboutJson(
      aboutJson,
      serverConfigJson: configJson,
      probedAt: DateTime.now(),
    );
  }
}
