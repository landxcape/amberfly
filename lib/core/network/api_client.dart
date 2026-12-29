import 'package:amberfly/core/config/app_config.dart';
import 'package:amberfly/core/network/interceptors/auth_interceptor.dart';
import 'package:amberfly/core/network/interceptors/logging_interceptor.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:dio/dio.dart';

class ApiClient {
  static Dio create(SecureStorage storage) {
    final dio = Dio(
      BaseOptions(
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        sendTimeout: AppConfig.sendTimeout,
      ),
    );

    dio.interceptors.add(AuthInterceptor(storage));
    dio.interceptors.add(loggingInterceptor());

    return dio;
  }
}
