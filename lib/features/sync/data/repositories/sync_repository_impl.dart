import 'dart:io';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/network/interceptors/auth_interceptor.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/sync/data/data_sources/local_data_sources/sync_local_data_source.dart';
import 'package:amberfly/features/sync/data/data_sources/remote_data_sources/sync_remote_data_source.dart';
import 'package:amberfly/features/sync/data/models/sync_mappers.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/domain/repositories/sync_repository.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

part 'sync_repository_push.dart';
part 'sync_repository_pull.dart';
part 'sync_repository_pull_transactions.dart';

class SyncRepositoryImpl implements SyncRepository {
  SyncRepositoryImpl(
    this._remote,
    this._local,
    this._networkInfo,
    this._secureStorage,
  );

  final SyncRemoteDataSource _remote;
  final SyncLocalDataSource _local;
  final NetworkInfo _networkInfo;
  final SecureStorage _secureStorage;

  static const Duration _probeFreshness = Duration(seconds: 5);

  Future<Result<SyncRunResultEntity>>? _activeSync;
  ServerReachability _lastReachability = ServerReachability.unknown;
  int? _lastStatusCode;
  String? _lastServerError;
  DateTime? _lastCheckedAt;

  @override
  Future<Result<SyncStatusEntity>> getStatus() {
    return ErrorHandler.guard(() async {
      final counts = await _local.getSyncCounts();
      final lastSyncedRaw = await _local.getSetting(StorageKeys.lastSyncedAt);
      final lastSyncedAt = lastSyncedRaw != null ? DateTime.tryParse(lastSyncedRaw) : null;

      final hasConfig = await _hasConnectionConfig();
      if (!hasConfig) {
        _setReachability(ServerReachability.notConfigured);
      } else if (_activeSync == null && _shouldRefreshProbe()) {
        await _probeServer();
      }

      return SyncStatusEntity(
        isOnline: _lastReachability == ServerReachability.reachable,
        isSyncing: _activeSync != null,
        pendingCount: counts.pending,
        failedCount: counts.failed,
        pendingCreates: counts.creates,
        pendingUpdates: counts.updates,
        pendingDeletes: counts.deletes,
        reachability: _lastReachability,
        lastStatusCode: _lastStatusCode,
        lastServerError: _lastServerError,
        lastCheckedAt: _lastCheckedAt,
        lastSyncedAt: lastSyncedAt,
      );
    });
  }

  @override
  Future<Result<List<SyncQueueItemEntity>>> getQueue() {
    return ErrorHandler.guard(() async {
      final rows = await _local.getAllQueueItems();
      return rows.map(SyncMappers.mapQueueRow).toList();
    });
  }

  @override
  Future<VoidResult> retryQueueItem(String queueItemId) {
    return ErrorHandler.guard(() async {
      await _local.resetQueueItemToPending(queueItemId);
      return unit;
    });
  }

  @override
  Future<VoidResult> discardQueueItem(String queueItemId) {
    return ErrorHandler.guard(() async {
      await _local.discardQueueItem(queueItemId);
      return unit;
    });
  }

  @override
  Future<VoidResult> resolveConflictAcceptServer(String queueItemId) {
    return ErrorHandler.guard(() async {
      final item = await _local.getQueueItemById(queueItemId);
      if (item == null) {
        throw const AppError.notFound('Sync queue item not found.');
      }
      if (item.entityType != SyncEntityTypes.transaction) {
        throw const AppError.validation('Only transaction conflicts can accept server state.');
      }
      final localTx = await _local.getTransactionByLocalId(item.entityLocalId);
      final remoteId = (item.remoteId?.trim().isNotEmpty == true)
          ? item.remoteId!.trim()
          : localTx?.remoteId?.trim();
      if (remoteId == null || remoteId.isEmpty) {
        throw const AppError.validation('Missing remote transaction ID.');
      }

      Map<String, dynamic> response;
      try {
        response = await _remote.getTransactionById(remoteId);
      } catch (e) {
        final err = _toAppError(e);
        if (err is NotFoundError) {
          await _local.acceptServerDeletedTransaction(
            queueItemId: queueItemId,
            localId: item.entityLocalId,
          );
          return unit;
        }
        rethrow;
      }

      final data = SyncMappers.extractDataObject(response);
      final now = DateTime.now().toUtc();
      final mapped = data != null
          ? SyncMappers.mapRemoteTransaction(
              data,
              now: now,
              existingLocalId: localTx?.localId,
              existingCreatedAt: localTx?.createdAt,
            )
          : null;
      if (mapped == null) {
        throw const AppError.server(
          statusCode: 500,
          message: 'Firefly III returned an empty transaction response.',
        );
      }

      await _local.acceptServerTransaction(
        queueItemId: queueItemId,
        localId: item.entityLocalId,
        serverRow: mapped,
      );
      _setReachability(ServerReachability.reachable);
      return unit;
    });
  }

  @override
  Future<Result<SyncRunResultEntity>> runSync({bool full = false}) {
    final active = _activeSync;
    if (active != null) return active;

    final future = _runSyncInternal(full: full);
    _activeSync = future;
    return future;
  }

  Future<Result<SyncRunResultEntity>> _runSyncInternal({required bool full}) async {
    try {
      return await ErrorHandler.guard(() async {
        final hasConfig = await _hasConnectionConfig();
        if (!hasConfig) {
          _setReachability(ServerReachability.notConfigured);
          return const SyncRunResultEntity(
            pushed: 0,
            pulled: 0,
            failed: 0,
            wasOffline: true,
            reachability: ServerReachability.notConfigured,
          );
        }

        final probe = await _probeServer();
        if (probe != ServerReachability.reachable) {
          return SyncRunResultEntity(
            pushed: 0,
            pulled: 0,
            failed: 0,
            wasOffline: probe == ServerReachability.offline ||
                probe == ServerReachability.serverUnreachable,
            reachability: probe,
            statusCode: _lastStatusCode,
            errorMessage: _lastServerError,
          );
        }

        var pushed = 0;
        var pulled = 0;
        var failed = 0;
        var wasOffline = false;
        var authFailed = false;
        ServerReachability endReachability = ServerReachability.reachable;
        final pushedRemoteTxIds = <String>{};
        final pushedRemoteAttachmentIds = <String>{};

        // Phase 1: push outbox FIFO before any pull so local pending edits are never clobbered.
        final pendingItems = await _local.getPendingQueueItems();
        for (final item in pendingItems) {
          await _local.markQueueInProgress(item.id);
          try {
            final pushedRemoteId = await _pushItem(item);
            if (pushedRemoteId != null && pushedRemoteId.isNotEmpty) {
              if (item.entityType == SyncEntityTypes.attachment) {
                pushedRemoteAttachmentIds.add(pushedRemoteId);
              } else {
                pushedRemoteTxIds.add(pushedRemoteId);
              }
            }
            pushed++;
          } catch (e) {
            final appError = _toAppError(e);
            final statusCode = _extractStatusCode(e);
            final nextAttempts = item.attempts + 1;

            if (appError.isOfflineOrTransient) {
              await _local.markQueuePendingFailure(
                item.id,
                attempts: nextAttempts,
                error: appError.displayMessage,
                statusCode: statusCode,
              );
              endReachability = await _classifyReachability(e, appError, statusCode);
              _setReachability(
                endReachability,
                statusCode: statusCode,
                errorMessage: appError.displayMessage,
              );
              wasOffline = true;
              break;
            }

            await _local.markQueueFailed(
              item.id,
              attempts: nextAttempts,
              error: appError.displayMessage,
              statusCode: statusCode,
            );
            if (item.entityType == SyncEntityTypes.transaction) {
              await _local.markTransactionFailed(
                localId: item.entityLocalId,
                error: appError.displayMessage,
              );
            } else if (item.entityType == SyncEntityTypes.attachment) {
              await _local.markAttachmentFailed(
                localId: item.entityLocalId,
                error: appError.displayMessage,
              );
            }
            failed++;

            if (appError is UnauthorizedError) {
              authFailed = true;
              endReachability = ServerReachability.authFailed;
              _setReachability(
                endReachability,
                statusCode: statusCode ?? 401,
                errorMessage: appError.displayMessage,
              );
              break;
            }
          }
        }

        // Phase 2: non-destructive pull reconciliation.
        if (!wasOffline && !authFailed) {
          try {
            pulled = await _pullAll(
              full: full,
              protectedRemoteTxIds: pushedRemoteTxIds,
              protectedRemoteAttachmentIds: pushedRemoteAttachmentIds,
            );
            await _local.setSetting(
              StorageKeys.lastSyncedAt,
              DateTime.now().toUtc().toIso8601String(),
            );
            _setReachability(ServerReachability.reachable);
          } catch (e) {
            final appError = _toAppError(e);
            final statusCode = _extractStatusCode(e);
            if (appError.isOfflineOrTransient) {
              endReachability = await _classifyReachability(e, appError, statusCode);
              _setReachability(
                endReachability,
                statusCode: statusCode,
                errorMessage: appError.displayMessage,
              );
              wasOffline = true;
            } else if (appError is UnauthorizedError) {
              endReachability = ServerReachability.authFailed;
              _setReachability(
                endReachability,
                statusCode: statusCode ?? 401,
                errorMessage: appError.displayMessage,
              );
              rethrow;
            } else {
              rethrow;
            }
          }
        }

        return SyncRunResultEntity(
          pushed: pushed,
          pulled: pulled,
          failed: failed,
          wasOffline: wasOffline,
          reachability: endReachability,
          statusCode: _lastStatusCode,
          errorMessage: _lastServerError,
        );
      });
    } finally {
      _activeSync = null;
    }
  }

  bool _shouldRefreshProbe() {
    final checked = _lastCheckedAt;
    if (checked == null) return true;
    return DateTime.now().toUtc().difference(checked) > _probeFreshness;
  }

  void _setReachability(
    ServerReachability reachability, {
    int? statusCode,
    String? errorMessage,
  }) {
    _lastReachability = reachability;
    _lastStatusCode = reachability == ServerReachability.reachable ? null : statusCode;
    _lastServerError = reachability == ServerReachability.reachable ? null : errorMessage;
    _lastCheckedAt = DateTime.now().toUtc();
  }

  Future<ServerReachability> _probeServer() async {
    try {
      final about = await _remote.getAbout();
      final data = SyncMappers.extractDataObject(about);
      final version = data?['version']?.toString().trim();
      final apiVersion = data?['api_version']?.toString().trim();
      if (version != null && version.isNotEmpty) {
        await _local.setSetting(StorageKeys.serverVersion, version);
      }
      if (apiVersion != null && apiVersion.isNotEmpty) {
        await _local.setSetting(StorageKeys.apiVersion, apiVersion);
      }
      _setReachability(ServerReachability.reachable);
      return ServerReachability.reachable;
    } catch (e) {
      final appError = _toAppError(e);
      final statusCode = _extractStatusCode(e);
      final reachability = await _classifyReachability(e, appError, statusCode);
      _setReachability(
        reachability,
        statusCode: statusCode,
        errorMessage: appError.displayMessage,
      );
      return reachability;
    }
  }

  Future<ServerReachability> _classifyReachability(
    Object error,
    AppError appError,
    int? statusCode,
  ) async {
    if (error is MissingConnectionConfigException) {
      return ServerReachability.notConfigured;
    }
    if (appError is UnauthorizedError || statusCode == 401 || statusCode == 403) {
      return ServerReachability.authFailed;
    }
    if (statusCode != null && statusCode >= 500) {
      return ServerReachability.serverUnreachable;
    }
    if (error is InsecureHttpException) {
      return ServerReachability.serverUnreachable;
    }
    if (error is DioException) {
      if (error.type == DioExceptionType.badCertificate) {
        return ServerReachability.serverUnreachable;
      }
      final inner = error.error;
      if (inner is HandshakeException) {
        return ServerReachability.serverUnreachable;
      }
      if (inner is SocketException) {
        final msg = inner.message.toLowerCase();
        // ECONNREFUSED (61 macOS/iOS, 111 Linux/Android) proves the host/router answered.
        final osCode = inner.osError?.errorCode;
        if (osCode == 61 || osCode == 111 || msg.contains('connection refused')) {
          return ServerReachability.serverUnreachable;
        }
      }
    }

    final hasInternet = await _networkInfo.hasInternetAccess;
    return hasInternet
        ? ServerReachability.serverUnreachable
        : ServerReachability.offline;
  }

  Future<bool> _hasConnectionConfig() async {
    final url = await _secureStorage.read(StorageKeys.serverUrl);
    final token = await _secureStorage.read(StorageKeys.personalAccessToken);
    return url != null && url.trim().isNotEmpty && token != null && token.trim().isNotEmpty;
  }

  AppError _toAppError(Object error) {
    if (error is AppError) return error;
    if (error is DioException) return ErrorHandler.mapDioException(error);
    if (error is InsecureHttpException) return AppError.insecureHttp(error.message);
    if (error is MissingConnectionConfigException) {
      return const AppError.unauthorized('Server connection is not configured.');
    }
    if (error is FormatException) return AppError.validation(error.message);
    return AppError.unknown(error.toString());
  }

  int? _extractStatusCode(Object error) {
    if (error is DioException) return error.response?.statusCode;
    if (error is ServerError) return error.statusCode;
    if (error is NotFoundError) return 404;
    if (error is UnauthorizedError) return 401;
    if (error is ValidationError) return 422;
    return null;
  }
}

String _formatApiDate(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}
