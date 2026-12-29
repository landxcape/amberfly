import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/network/base_response.dart';
import 'package:amberfly/core/network/interceptors/auth_interceptor.dart';
import 'package:amberfly/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

class ErrorHandler {
  const ErrorHandler._();

  static Future<Either<AppError, T>> guard<T>(Future<T> Function() action) async {
    try {
      final result = await action();

      final dynamic dynamicResult = result;
      if (dynamicResult is IBaseResponse && !dynamicResult.success) {
        return Left(
          AppError.server(
            statusCode: 200,
            message: dynamicResult.message,
          ),
        );
      }

      return Right(result);
    } on DioException catch (e) {
      return Left(mapDioException(e));
    } on InsecureHttpException catch (e) {
      return Left(AppError.insecureHttp(e.message));
    } on MissingConnectionConfigException {
      return const Left(AppError.unauthorized('Server connection is not configured.'));
    } on FormatException catch (e) {
      return Left(AppError.validation(e.message));
    } catch (e, stack) {
      logger.error('Unhandled exception', error: e, stackTrace: stack);
      return Left(AppError.unknown(e.toString()));
    }
  }

  static AppError mapDioException(DioException e) {
    final inner = e.error;
    if (inner is InsecureHttpException) {
      return AppError.insecureHttp(inner.message);
    }
    if (inner is MissingConnectionConfigException) {
      return const AppError.unauthorized('Server connection is not configured.');
    }

    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const AppError.network('Connection timed out.'),
      DioExceptionType.connectionError => const AppError.network('Could not reach the Firefly III server.'),
      DioExceptionType.cancel => const AppError.network('Request cancelled.'),
      _ => _mapStatusCode(e.response?.statusCode, e.response?.data),
    };
  }

  static AppError _mapStatusCode(int? code, dynamic data) {
    if (code == 401 || code == 403) {
      return const AppError.unauthorized('Authentication failed. Check your Personal Access Token.');
    }
    if (code == 404) {
      return const AppError.notFound('Resource not found on server.');
    }
    if (code == 422 && data is Map<String, dynamic>) {
      final message = data['message'] is String ? data['message'] as String : 'Validation failed.';
      final rawErrors = data['errors'];
      final fieldErrors = <String, List<String>>{};
      if (rawErrors is Map<String, dynamic>) {
        for (final entry in rawErrors.entries) {
          final v = entry.value;
          if (v is List) {
            fieldErrors[entry.key] = v.map((e) => e.toString()).toList();
          }
        }
      }
      return AppError.validation(message, fieldErrors: fieldErrors);
    }
    if (code != null && code >= 400) {
      final msg = data is Map<String, dynamic> && data['message'] is String ? data['message'] as String : 'Server error ($code).';
      return AppError.server(statusCode: code, message: msg);
    }
    return const AppError.network('Network connection failed.');
  }
}
