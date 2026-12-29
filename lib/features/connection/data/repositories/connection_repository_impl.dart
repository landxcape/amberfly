import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/core/utils/url_validator.dart';
import 'package:amberfly/features/connection/data/data_sources/local_data_sources/connection_local_data_source.dart';
import 'package:amberfly/features/connection/data/data_sources/remote_data_sources/connection_remote_data_source.dart';
import 'package:amberfly/features/connection/data/models/requests/connection_request_model.dart';
import 'package:amberfly/features/connection/data/models/responses/connection_response_model.dart';
import 'package:amberfly/features/connection/domain/entities/connection_entity.dart';
import 'package:amberfly/features/connection/domain/repositories/connection_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repository_kit/repository_kit.dart';

class ConnectionRepositoryImpl implements ConnectionRepository {
  const ConnectionRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
  );

  final ConnectionRemoteDataSource _remoteDataSource;
  final ConnectionLocalDataSource _localDataSource;

  /// Streams offline-first cache/remote state transitions via [RKitRepository].
  Stream<RKitState<ConnectionEntity>> watchConnection() async* {
    final local = await _localDataSource.getConnection();
    final url = local.serverUrl;
    final token = local.token;
    if (url == null || url.isEmpty || token == null || token.trim().isEmpty) {
      yield RKitCache<ConnectionEntity>(local.toEntity());
      return;
    }

    yield* _ConnectionSyncRepository(
      request: ConnectionRequestModel(
        serverUrl: url,
        token: token.trim(),
        allowInsecureHttp: local.allowInsecureHttp,
      ),
      remoteDataSource: _remoteDataSource,
      localDataSource: _localDataSource,
    ).watch();
  }

  @override
  Future<Result<ConnectionEntity>> getConnection() {
    return ErrorHandler.guard(() async {
      final local = await _localDataSource.getConnection();
      return local.toEntity();
    });
  }

  @override
  Future<Result<ConnectionEntity>> probeAndSaveConnection({
    required String serverUrl,
    required String token,
    required bool allowInsecureHttp,
  }) async {
    final trimmedUrl = serverUrl.trim();
    final trimmedToken = token.trim();

    if (!UrlValidator.isValidServerUrl(trimmedUrl)) {
      return const Left(AppError.validation('Enter a valid http:// or https:// URL.'));
    }

    if (UrlValidator.isInsecureHttp(trimmedUrl) && !allowInsecureHttp) {
      return const Left(
        AppError.insecureHttp('HTTPS is required unless LAN HTTP is enabled.'),
      );
    }

    if (trimmedToken.isEmpty) {
      return const Left(AppError.validation('Personal Access Token is required.'));
    }

    final normalizedRoot = UrlValidator.normalizeServerRoot(trimmedUrl);

    return ErrorHandler.guard(() async {
      final response = await _remoteDataSource.probeConnection(
        ConnectionRequestModel(
          serverUrl: normalizedRoot,
          token: trimmedToken,
          allowInsecureHttp: allowInsecureHttp,
        ),
      );

      await _localDataSource.saveConnection(
        serverUrl: normalizedRoot,
        token: trimmedToken,
        allowInsecureHttp: allowInsecureHttp,
        serverVersion: response.serverVersion,
        apiVersion: response.apiVersion,
        serverConfigJson: response.serverConfigJson,
      );

      return response.toEntity(
        serverUrl: normalizedRoot,
        allowInsecureHttp: allowInsecureHttp,
        hasToken: true,
      );
    });
  }

  @override
  Future<Result<Unit>> disconnect() {
    return ErrorHandler.guard(() async {
      await _localDataSource.clearConnection();
      return unit;
    });
  }
}

class _ConnectionSyncRepository extends RKitRepository<ConnectionEntity, ConnectionResponseModel> {
  _ConnectionSyncRepository({
    required this.request,
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final ConnectionRequestModel request;
  final ConnectionRemoteDataSource remoteDataSource;
  final ConnectionLocalDataSource localDataSource;

  @override
  Future<ConnectionEntity?> load() async {
    final cached = await localDataSource.getConnection();
    return cached.toEntity();
  }

  @override
  Future<ConnectionResponseModel> fetch() {
    return remoteDataSource.probeConnection(request);
  }

  @override
  Future<ConnectionEntity> persist(ConnectionResponseModel response) async {
    await localDataSource.saveConnection(
      serverUrl: request.serverUrl,
      token: request.token,
      allowInsecureHttp: request.allowInsecureHttp,
      serverVersion: response.serverVersion,
      apiVersion: response.apiVersion,
      serverConfigJson: response.serverConfigJson,
    );
    return response.toEntity(
      serverUrl: request.serverUrl,
      allowInsecureHttp: request.allowInsecureHttp,
      hasToken: true,
    );
  }
}
