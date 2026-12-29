import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_run_result_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/domain/usecases/discard_queue_item_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/get_sync_queue_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/get_sync_status_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/retry_queue_item_usecase.dart';
import 'package:amberfly/features/sync/domain/usecases/run_sync_usecase.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_pill_adapter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSyncStatus extends Mock implements GetSyncStatusUseCase {}

class _MockGetSyncQueue extends Mock implements GetSyncQueueUseCase {}

class _MockRunSync extends Mock implements RunSyncUseCase {}

class _MockRetryItem extends Mock implements RetryQueueItemUseCase {}

class _MockDiscardItem extends Mock implements DiscardQueueItemUseCase {}

void main() {
  late _MockGetSyncStatus getStatus;
  late _MockGetSyncQueue getQueue;
  late _MockRunSync runSync;
  late _MockRetryItem retryItem;
  late _MockDiscardItem discardItem;

  setUp(() {
    getStatus = _MockGetSyncStatus();
    getQueue = _MockGetSyncQueue();
    runSync = _MockRunSync();
    retryItem = _MockRetryItem();
    discardItem = _MockDiscardItem();
  });

  SyncBloc buildBloc() => SyncBloc(
        getSyncStatusUseCase: getStatus,
        getSyncQueueUseCase: getQueue,
        runSyncUseCase: runSync,
        retryQueueItemUseCase: retryItem,
        discardQueueItemUseCase: discardItem,
      );

  Widget wrap(SyncBloc bloc) => MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: BlocProvider<SyncBloc>.value(
            value: bloc,
            child: const Column(
              children: [
                SyncStatusDotAdapter(),
                SyncStatusPillAdapter(),
              ],
            ),
          ),
        ),
      );

  testWidgets(
    'shows distinct Server down label when serverUnreachable vs Offline when offline',
    (tester) async {
      const onlineStatus = SyncStatusEntity(
        isOnline: true,
        isSyncing: false,
        pendingCount: 0,
        failedCount: 0,
        reachability: ServerReachability.reachable,
      );
      const serverDownResult = SyncRunResultEntity(
        pushed: 0,
        pulled: 0,
        failed: 0,
        wasOffline: true,
        reachability: ServerReachability.serverUnreachable,
        statusCode: 502,
      );
      const offlineStatus = SyncStatusEntity(
        isOnline: false,
        isSyncing: false,
        pendingCount: 0,
        failedCount: 0,
        reachability: ServerReachability.offline,
      );

      when(() => getStatus()).thenAnswer((_) async => const Right(onlineStatus));
      when(() => getQueue())
          .thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));
      when(() => runSync()).thenAnswer((_) async => const Right(serverDownResult));

      final bloc = buildBloc()..add(const SyncEvent.loadRequested());
      addTearDown(bloc.close);

      await tester.pumpWidget(wrap(bloc));
      await tester.pumpAndSettle();

      expect(find.text('sync.pill_offline'), findsNothing);
      expect(find.text('sync.pill_server_unavailable'), findsNothing);

      bloc.add(const SyncEvent.syncRequested());
      await tester.pumpAndSettle();
      expect(find.text('sync.pill_server_unavailable'), findsNWidgets(2));
      expect(find.text('sync.pill_offline'), findsNothing);

      when(() => getStatus()).thenAnswer((_) async => const Right(offlineStatus));
      bloc.add(const SyncEvent.refreshRequested());
      await tester.pumpAndSettle();
      expect(find.text('sync.pill_offline'), findsNWidgets(2));
      expect(find.text('sync.pill_server_unavailable'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('surfaces authFailed and notConfigured distinctly', (tester) async {
    const authStatus = SyncStatusEntity(
      isOnline: false,
      isSyncing: false,
      pendingCount: 0,
      failedCount: 0,
      reachability: ServerReachability.authFailed,
      lastStatusCode: 401,
    );
    const unconfiguredStatus = SyncStatusEntity(
      isOnline: false,
      isSyncing: false,
      pendingCount: 0,
      failedCount: 0,
      reachability: ServerReachability.notConfigured,
    );

    when(() => getStatus()).thenAnswer((_) async => const Right(authStatus));
    when(() => getQueue())
        .thenAnswer((_) async => const Right(<SyncQueueItemEntity>[]));

    final bloc = buildBloc()..add(const SyncEvent.loadRequested());
    addTearDown(bloc.close);

    await tester.pumpWidget(wrap(bloc));
    await tester.pumpAndSettle();
    expect(find.text('sync.pill_auth_failed'), findsNWidgets(2));

    when(() => getStatus()).thenAnswer((_) async => const Right(unconfiguredStatus));
    bloc.add(const SyncEvent.refreshRequested());
    await tester.pumpAndSettle();
    expect(find.text('sync.pill_not_configured'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
