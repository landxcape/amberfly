import 'dart:async';

import 'package:amberfly/core/constants/domain_constants.dart';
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
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockGetSyncStatusUseCase extends Mock implements GetSyncStatusUseCase {}

class MockGetSyncQueueUseCase extends Mock implements GetSyncQueueUseCase {}

class MockRunSyncUseCase extends Mock implements RunSyncUseCase {}

class MockRetryQueueItemUseCase extends Mock implements RetryQueueItemUseCase {}

class MockDiscardQueueItemUseCase extends Mock implements DiscardQueueItemUseCase {}

class MockAcceptServerConflictUseCase extends Mock implements AcceptServerConflictUseCase {}

class MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late MockGetSyncStatusUseCase mockGetStatus;
  late MockGetSyncQueueUseCase mockGetQueue;
  late MockRunSyncUseCase mockRunSync;
  late MockRetryQueueItemUseCase mockRetryItem;
  late MockDiscardQueueItemUseCase mockDiscardItem;
  late MockAcceptServerConflictUseCase mockAcceptServer;
  late MockNetworkInfo mockNetworkInfo;
  late StreamController<bool> connectivityController;

  final now = DateTime.utc(2026, 12, 25, 10);

  const idleStatus = SyncStatusEntity(
    isOnline: true,
    isSyncing: false,
    pendingCount: 1,
    failedCount: 0,
  );

  final sampleItem = SyncQueueItemEntity(
    id: 'q-1',
    entityType: SyncEntityTypes.transaction,
    entityLocalId: 'tx-1',
    operation: SyncStates.pendingCreate,
    status: SyncQueueStatus.pending,
    attempts: 0,
    externalId: 'tx-1',
    summary: 'Coffee',
    createdAt: now,
    updatedAt: now,
  );

  SyncBloc buildBloc() => SyncBloc(
        getSyncStatusUseCase: mockGetStatus,
        getSyncQueueUseCase: mockGetQueue,
        runSyncUseCase: mockRunSync,
        retryQueueItemUseCase: mockRetryItem,
        discardQueueItemUseCase: mockDiscardItem,
        acceptServerConflictUseCase: mockAcceptServer,
        networkInfo: mockNetworkInfo,
      );

  setUp(() {
    mockGetStatus = MockGetSyncStatusUseCase();
    mockGetQueue = MockGetSyncQueueUseCase();
    mockRunSync = MockRunSyncUseCase();
    mockRetryItem = MockRetryQueueItemUseCase();
    mockDiscardItem = MockDiscardQueueItemUseCase();
    mockAcceptServer = MockAcceptServerConflictUseCase();
    mockNetworkInfo = MockNetworkInfo();
    connectivityController = StreamController<bool>.broadcast();
    when(() => mockNetworkInfo.onConnectivityChanged)
        .thenAnswer((_) => connectivityController.stream);
  });

  tearDown(() async {
    await connectivityController.close();
  });

  group('SyncBloc', () {
    blocTest<SyncBloc, SyncState>(
      'emits [loading, loaded] when loadRequested succeeds',
      build: () {
        when(() => mockGetStatus()).thenAnswer((_) async => const Right(idleStatus));
        when(() => mockGetQueue()).thenAnswer((_) async => Right(<SyncQueueItemEntity>[sampleItem]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.loadRequested()),
      expect: () => <SyncState>[
        const SyncState.loading(),
        SyncState.loaded(
          status: idleStatus,
          items: <SyncQueueItemEntity>[sampleItem],
        ),
      ],
    );

    blocTest<SyncBloc, SyncState>(
      'emits [loading, error] when getStatus fails',
      build: () {
        when(() => mockGetStatus()).thenAnswer((_) async => const Left(AppError.storage('DB read failed')));
        when(() => mockGetQueue()).thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.loadRequested()),
      expect: () => const <SyncState>[
        SyncState.loading(),
        SyncState.error(AppError.storage('DB read failed')),
      ],
    );

    blocTest<SyncBloc, SyncState>(
      'syncRequested toggles isSyncing then reloads with lastResult',
      seed: () => SyncState.loaded(
        status: idleStatus,
        items: <SyncQueueItemEntity>[sampleItem],
      ),
      build: () {
        const result = SyncRunResultEntity(
          pushed: 1,
          pulled: 2,
          failed: 0,
          wasOffline: false,
        );
        const syncedStatus = SyncStatusEntity(
          isOnline: true,
          isSyncing: false,
          pendingCount: 0,
          failedCount: 0,
        );
        when(() => mockRunSync()).thenAnswer((_) async => const Right(result));
        when(() => mockGetStatus()).thenAnswer((_) async => const Right(syncedStatus));
        when(() => mockGetQueue()).thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.syncRequested()),
      expect: () => <SyncState>[
        SyncState.loaded(
          status: idleStatus.copyWith(isSyncing: true),
          items: <SyncQueueItemEntity>[sampleItem],
        ),
        const SyncState.loaded(
          status: SyncStatusEntity(
            isOnline: true,
            isSyncing: false,
            pendingCount: 0,
            failedCount: 0,
          ),
          items: <SyncQueueItemEntity>[],
          lastResult: SyncRunResultEntity(
            pushed: 1,
            pulled: 2,
            failed: 0,
            wasOffline: false,
          ),
        ),
      ],
    );

    blocTest<SyncBloc, SyncState>(
      'syncRequested surfaces offline result calmly without error state',
      seed: () => SyncState.loaded(
        status: idleStatus,
        items: <SyncQueueItemEntity>[sampleItem],
      ),
      build: () {
        const offlineResult = SyncRunResultEntity(
          pushed: 0,
          pulled: 0,
          failed: 0,
          wasOffline: true,
        );
        const offlineStatus = SyncStatusEntity(
          isOnline: false,
          isSyncing: false,
          pendingCount: 1,
          failedCount: 0,
        );
        when(() => mockRunSync()).thenAnswer((_) async => const Right(offlineResult));
        when(() => mockGetStatus()).thenAnswer((_) async => const Right(offlineStatus));
        when(() => mockGetQueue()).thenAnswer((_) async => Right(<SyncQueueItemEntity>[sampleItem]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.syncRequested()),
      expect: () => <SyncState>[
        SyncState.loaded(
          status: idleStatus.copyWith(isSyncing: true),
          items: <SyncQueueItemEntity>[sampleItem],
        ),
        SyncState.loaded(
          status: const SyncStatusEntity(
            isOnline: false,
            isSyncing: false,
            pendingCount: 1,
            failedCount: 0,
          ),
          items: <SyncQueueItemEntity>[sampleItem],
          lastResult: const SyncRunResultEntity(
            pushed: 0,
            pulled: 0,
            failed: 0,
            wasOffline: true,
          ),
        ),
      ],
    );

    blocTest<SyncBloc, SyncState>(
      'retryItemRequested resets item, runs sync, and reloads',
      seed: () => SyncState.loaded(
        status: idleStatus.copyWith(pendingCount: 0, failedCount: 1),
        items: <SyncQueueItemEntity>[sampleItem.copyWith(status: SyncQueueStatus.failed)],
      ),
      build: () {
        when(() => mockRetryItem('q-1')).thenAnswer((_) async => const Right(unit));
        when(() => mockRunSync()).thenAnswer(
          (_) async => const Right(
            SyncRunResultEntity(
              pushed: 1,
              pulled: 0,
              failed: 0,
              wasOffline: false,
            ),
          ),
        );
        when(() => mockGetStatus()).thenAnswer(
          (_) async => const Right(
            SyncStatusEntity(
              isOnline: true,
              isSyncing: false,
              pendingCount: 0,
              failedCount: 0,
            ),
          ),
        );
        when(() => mockGetQueue()).thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.retryItemRequested('q-1')),
      verify: (_) {
        verify(() => mockRetryItem('q-1')).called(1);
        verify(() => mockRunSync()).called(1);
      },
    );

    blocTest<SyncBloc, SyncState>(
      'discardItemRequested deletes queue item and reloads',
      seed: () => SyncState.loaded(
        status: idleStatus,
        items: <SyncQueueItemEntity>[sampleItem],
      ),
      build: () {
        when(() => mockDiscardItem('q-1')).thenAnswer((_) async => const Right(unit));
        when(() => mockGetStatus()).thenAnswer(
          (_) async => const Right(
            SyncStatusEntity(
              isOnline: true,
              isSyncing: false,
              pendingCount: 0,
              failedCount: 0,
            ),
          ),
        );
        when(() => mockGetQueue()).thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.discardItemRequested('q-1')),
      verify: (_) {
        verify(() => mockDiscardItem('q-1')).called(1);
      },
      expect: () => const <SyncState>[
        SyncState.loaded(
          status: SyncStatusEntity(
            isOnline: true,
            isSyncing: false,
            pendingCount: 0,
            failedCount: 0,
          ),
          items: <SyncQueueItemEntity>[],
        ),
      ],
    );

    blocTest<SyncBloc, SyncState>(
      'retryItemRequested is ignored while syncing',
      seed: () => SyncState.loaded(
        status: idleStatus.copyWith(isSyncing: true, failedCount: 1),
        items: <SyncQueueItemEntity>[sampleItem.copyWith(status: SyncQueueStatus.failed)],
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SyncEvent.retryItemRequested('q-1')),
      expect: () => const <SyncState>[],
      verify: (_) {
        verifyNever(() => mockRetryItem(any()));
        verifyNever(() => mockRunSync());
      },
    );

    blocTest<SyncBloc, SyncState>(
      'loadRequested preserves isSyncing from getStatus',
      build: () {
        when(() => mockGetStatus()).thenAnswer(
          (_) async => Right(idleStatus.copyWith(isSyncing: true)),
        );
        when(() => mockGetQueue()).thenAnswer(
          (_) async => Right(<SyncQueueItemEntity>[sampleItem]),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.loadRequested()),
      expect: () => <SyncState>[
        const SyncState.loading(),
        SyncState.loaded(
          status: idleStatus.copyWith(isSyncing: true),
          items: <SyncQueueItemEntity>[sampleItem],
        ),
      ],
    );

    blocTest<SyncBloc, SyncState>(
      'acceptServerRequested invokes usecase and reloads',
      seed: () => SyncState.loaded(
        status: idleStatus.copyWith(failedCount: 1, pendingCount: 0),
        items: <SyncQueueItemEntity>[sampleItem.copyWith(status: SyncQueueStatus.failed, remoteId: '42')],
      ),
      build: () {
        when(() => mockAcceptServer('q-1')).thenAnswer((_) async => const Right(unit));
        when(() => mockGetStatus()).thenAnswer(
          (_) async => const Right(
            SyncStatusEntity(
              isOnline: true,
              isSyncing: false,
              pendingCount: 0,
              failedCount: 0,
            ),
          ),
        );
        when(() => mockGetQueue()).thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const SyncEvent.acceptServerRequested('q-1')),
      verify: (_) {
        verify(() => mockAcceptServer('q-1')).called(1);
      },
    );

    blocTest<SyncBloc, SyncState>(
      'reconnect transition triggers sync when pending items exist',
      seed: () => SyncState.loaded(
        status: idleStatus.copyWith(isOnline: false, pendingCount: 1),
        items: <SyncQueueItemEntity>[sampleItem],
      ),
      build: () {
        when(() => mockRunSync()).thenAnswer(
          (_) async => const Right(
            SyncRunResultEntity(pushed: 1, pulled: 0, failed: 0, wasOffline: false),
          ),
        );
        when(() => mockGetStatus()).thenAnswer(
          (_) async => const Right(
            SyncStatusEntity(isOnline: true, isSyncing: false, pendingCount: 0, failedCount: 0),
          ),
        );
        when(() => mockGetQueue()).thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
        return buildBloc();
      },
      act: (_) async {
        connectivityController
          ..add(false)
          ..add(true);
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(() => mockRunSync()).called(1);
      },
    );
  });
}
