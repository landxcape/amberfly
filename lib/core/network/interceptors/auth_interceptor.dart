import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/core/utils/url_validator.dart';
import 'package:dio/dio.dart';

class InsecureHttpException implements Exception {
  const InsecureHttpException([this.message = 'Insecure HTTP is blocked. Enable LAN HTTP in settings or use HTTPS.']);
  final String message;

  @override
  String toString() => message;
}

class MissingConnectionConfigException implements Exception {
  const MissingConnectionConfigException();
}

/// Optional per-request overrides used when probing a candidate server before saving.
class RequestOverrides {
  const RequestOverrides._();
  static const String baseUrl = 'amberfly_override_base_url';
  static const String token = 'amberfly_override_token';
  static const String allowInsecureHttp = 'amberfly_override_allow_insecure_http';
}

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final SecureStorage _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Accept'] = AppConstants.acceptHeader;
    options.headers['Content-Type'] = 'application/json';

    final overrideBaseUrl = options.extra[RequestOverrides.baseUrl] as String?;
    final overrideToken = options.extra[RequestOverrides.token] as String?;
    final overrideAllowHttp = options.extra[RequestOverrides.allowInsecureHttp] as bool?;

    final rawBaseUrl = overrideBaseUrl ?? await _storage.read(StorageKeys.serverUrl);
    final token = overrideToken ?? await _storage.read(StorageKeys.personalAccessToken);
    final allowHttp = overrideAllowHttp ?? ((await _storage.read(StorageKeys.allowInsecureHttp)) == 'true');

    if (rawBaseUrl == null || rawBaseUrl.trim().isEmpty) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: const MissingConnectionConfigException(),
          type: DioExceptionType.unknown,
        ),
      );
      return;
    }

    final normalizedBase = UrlValidator.normalizeApiBaseUrl(rawBaseUrl);
    if (UrlValidator.isInsecureHttp(normalizedBase) && !allowHttp) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: const InsecureHttpException(),
          type: DioExceptionType.unknown,
        ),
      );
      return;
    }

    options.baseUrl = normalizedBase;

    if (token != null && token.trim().isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${token.trim()}';
    }

    super.onRequest(options, handler);
  }
}
