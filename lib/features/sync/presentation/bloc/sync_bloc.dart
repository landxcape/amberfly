import 'dart:async';

import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/domain/usecases/accept_server_conflict_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/discard_queue_item_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/get_sync_queue_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/get_sync_status_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/retry_queue_item_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/run_sync_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_bloc.freezed.dart';
part 'sync_event.dart';
part 'sync_state.dart';

class SyncBloc extends Bloc<SyncEvent, SyncState> {
  SyncBloc({
    required GetSyncStatusUseCase getSyncStatusUseCase,
    required GetSyncQueueUseCase getSyncQueueUseCase,
    required RunSyncUseCase runSyncUseCase,
    required RetryQueueItemUseCase retryQueueItemUseCase,
    required DiscardQueueItemUseCase discardQueueItemUseCase,
    AcceptServerConflictUseCase? acceptServerConflictUseCase,
    this._networkInfo,
  })  : _getStatus = getSyncStatusUseCase,
        _getQueue = getSyncQueueUseCase,
        _runSync = runSyncUseCase,
        _retryItem = retryQueueItemUseCase,
        _discardItem = discardQueueItemUseCase,
        _acceptServer = acceptServerConflictUseCase,
        super(const SyncState.initial()) {
    on<SyncLoadRequested>(_onLoadRequested);
    on<SyncRefreshRequested>(_onRefreshRequested);
    on<SyncNowRequested>(_onSyncRequested);
    on<SyncFullNowRequested>(_onFullSyncRequested);
    on<SyncRetryItemRequested>(_onRetryItemRequested);
    on<SyncDiscardItemRequested>(_onDiscardItemRequested);
    on<SyncAcceptServerRequested>(_onAcceptServerRequested);

    final connectivity = _networkInfo?.onConnectivityChanged;
    if (connectivity != null) {
      _connectivitySub = connectivity.listen(_onConnectivityChanged);
    }
  }

  final GetSyncStatusUseCase _getStatus;
  final GetSyncQueueUseCase _getQueue;
  final RunSyncUseCase _runSync;
  final RetryQueueItemUseCase _retryItem;
  final DiscardQueueItemUseCase _discardItem;
  final AcceptServerConflictUseCase? _acceptServer;
  final NetworkInfo? _networkInfo;
  StreamSubscription<bool>? _connectivitySub;
  bool? _wasConnected;

  Future<void> _onConnectivityChanged(bool isConnected) async {
    final prev = _wasConnected;
    _wasConnected = isConnected;
    if (!isConnected || prev == true) return;

    final current = state;
    if (current is SyncLoaded) {
      if (!current.status.isSyncing && current.status.pendingCount > 0) {
        add(const SyncEvent.syncRequested());
      }
      return;
    }

    final statusResult = await _getStatus();
    if (isClosed) return;
    statusResult.fold(
      (_) {},
      (status) {
        if (!status.isSyncing && status.pendingCount > 0) {
          add(const SyncEvent.syncRequested());
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _connectivitySub?.cancel();
    return super.close();
  }

  Future<void> _onLoadRequested(
    SyncLoadRequested event,
    Emitter<SyncState> emit,
  ) async {
    emit(const SyncState.loading());
    await _reload(emit);
  }

  Future<void> _onRefreshRequested(
    SyncRefreshRequested event,
    Emitter<SyncState> emit,
  ) async {
    final prevResult = state is SyncLoaded ? (state as SyncLoaded).lastResult : null;
    await _reload(emit, lastResult: prevResult);
  }

  Future<void> _onSyncRequested(
    SyncNowRequested event,
    Emitter<SyncState> emit,
  ) =>
      _runAndReload(emit, full: false);

  Future<void> _onFullSyncRequested(
    SyncFullNowRequested event,
    Emitter<SyncState> emit,
  ) =>
      _runAndReload(emit, full: true);

  Future<void> _runAndReload(
    Emitter<SyncState> emit, {
    required bool full,
  }) async {
    final current = state;
    if (current is SyncLoaded) {
      if (current.status.isSyncing) return;
      emit(
        current.copyWith(
          status: current.status.copyWith(isSyncing: true),
          actionError: null,
        ),
      );
    }

    final syncResult = await _runSync(full: full);
    await syncResult.fold(
      (error) async {
        await _reload(emit, actionError: error);
      },
      (result) async {
        await _reload(emit, lastResult: result);
      },
    );
  }

  Future<void> _onRetryItemRequested(
    SyncRetryItemRequested event,
    Emitter<SyncState> emit,
  ) async {
    final current = state;
    if (current is SyncLoaded && current.status.isSyncing) return;

    final retryResult = await _retryItem(event.itemId);
    final retryFailed = retryResult.fold<AppError?>((e) => e, (_) => null);
    if (retryFailed != null) {
      await _reload(emit, actionError: retryFailed);
      return;
    }

    if (current is SyncLoaded) {
      emit(
        current.copyWith(
          status: current.status.copyWith(isSyncing: true),
          actionError: null,
        ),
      );
    }

    final syncResult = await _runSync();
    await syncResult.fold(
      (error) async {
        await _reload(emit, actionError: error);
      },
      (result) async {
        await _reload(emit, lastResult: result);
      },
    );
  }

  Future<void> _onDiscardItemRequested(
    SyncDiscardItemRequested event,
    Emitter<SyncState> emit,
  ) async {
    final prevResult = state is SyncLoaded ? (state as SyncLoaded).lastResult : null;
    final result = await _discardItem(event.itemId);
    final discardError = result.fold<AppError?>((e) => e, (_) => null);
    await _reload(
      emit,
      lastResult: prevResult,
      actionError: discardError,
    );
  }

  Future<void> _onAcceptServerRequested(
    SyncAcceptServerRequested event,
    Emitter<SyncState> emit,
  ) async {
    final useCase = _acceptServer;
    if (useCase == null) return;
    final current = state;
    if (current is SyncLoaded && current.status.isSyncing) return;

    final prevResult = current is SyncLoaded ? current.lastResult : null;
    final result = await useCase(event.itemId);
    final acceptError = result.fold<AppError?>((e) => e, (_) => null);
    await _reload(
      emit,
      lastResult: prevResult,
      actionError: acceptError,
    );
  }

  Future<void> _reload(
    Emitter<SyncState> emit, {
    SyncRunResultEntity? lastResult,
    AppError? actionError,
  }) async {
    final statusResult = await _getStatus();
    final queueResult = await _getQueue();

    final statusError = statusResult.fold<AppError?>((e) => e, (_) => null);
    final queueError = queueResult.fold<AppError?>((e) => e, (_) => null);
    final status = statusResult.getOrElse(
      (_) => const SyncStatusEntity(
        isOnline: false,
        isSyncing: false,
        pendingCount: 0,
        failedCount: 0,
      ),
    );
    final items = queueResult.getOrElse((_) => const <SyncQueueItemEntity>[]);

    final firstError = statusError ?? queueError;
    if (firstError != null) {
      emit(SyncState.error(firstError));
      return;
    }

    emit(
      SyncState.loaded(
        status: status,
        items: items,
        lastResult: lastResult,
        actionError: actionError,
      ),
    );
  }
}
