import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_error.freezed.dart';

@freezed
sealed class AppError with _$AppError {
  const factory AppError.network([@Default('NETWORK_ERROR') String message]) = NetworkError;
  const factory AppError.server({required int statusCode, required String message}) = ServerError;
  const factory AppError.unauthorized([@Default('UNAUTHORIZED') String message]) = UnauthorizedError;
  const factory AppError.notFound([@Default('NOT_FOUND') String message]) = NotFoundError;
  const factory AppError.validation(String message, {@Default(<String, List<String>>{}) Map<String, List<String>> fieldErrors}) = ValidationError;
  const factory AppError.insecureHttp([@Default('INSECURE_HTTP_BLOCKED') String message]) = InsecureHttpError;
  const factory AppError.storage([@Default('STORAGE_ERROR') String message]) = StorageError;
  const factory AppError.conflict(String message) = ConflictError;
  const factory AppError.unknown([@Default('UNKNOWN_ERROR') String message]) = UnknownError;
}

extension AppErrorX on AppError {
  String get displayMessage => when(
        network: (m) => m,
        server: (_, m) => m,
        unauthorized: (m) => m,
        notFound: (m) => m,
        validation: (m, _) => m,
        insecureHttp: (m) => m,
        storage: (m) => m,
        conflict: (m) => m,
        unknown: (m) => m,
      );

  bool get isOfflineOrTransient => maybeWhen(
        network: (_) => true,
        server: (statusCode, _) => statusCode >= 500 || statusCode == 429,
        orElse: () => false,
      );
}
