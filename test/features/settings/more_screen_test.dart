import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/features/settings/presentation/screens/more_screen.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _MockSyncBloc extends MockBloc<SyncEvent, SyncState> implements SyncBloc {}

void main() {
  late _MockSettingsBloc settingsBloc;
  late _MockSyncBloc syncBloc;

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    syncBloc = _MockSyncBloc();
  });

  Widget buildSubject() {
    return MaterialApp(
      theme: AppTheme.darkFor('nordic'),
      home: MultiBlocProvider(
        providers: [
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
          BlocProvider<SyncBloc>.value(value: syncBloc),
        ],
        child: const MoreScreen(),
      ),
    );
  }

  testWidgets(
      'MoreScreen renders sync center, backups, categories, and dispatches sync actions',
      (tester) async {
    const settings = SettingsEntity(themePreset: 'nordic');
    const syncStatus = SyncStatusEntity(
      isOnline: true,
      isSyncing: false,
      pendingCount: 2,
      failedCount: 0,
      pendingCreates: 1,
      pendingUpdates: 1,
    );

    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.loaded(settings));
    when(() => syncBloc.state).thenReturn(
      const SyncState.loaded(
        status: syncStatus,
        items: <SyncQueueItemEntity>[],
      ),
    );

    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    expect(find.text('more.sync_center'), findsOneWidget);
    expect(find.text('sync.diff_summary'), findsOneWidget);
    expect(find.text('more.backups_open'), findsOneWidget);
    expect(find.text('categories.title'), findsOneWidget);

    await tester.tap(find.text('sync.sync_all'));
    verify(() => syncBloc.add(const SyncEvent.syncRequested())).called(1);

    await tester.tap(find.text('sync.full_sync'));
    verify(() => syncBloc.add(const SyncEvent.fullSyncRequested())).called(1);
  });

  testWidgets('MoreScreen shows error state and retries on tap',
      (tester) async {
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.error('Load failed'));
    when(() => syncBloc.state).thenReturn(const SyncState.initial());

    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    expect(find.text('Load failed'), findsOneWidget);
    await tester.tap(find.text('common.retry'));
    verify(() => settingsBloc.add(const SettingsEvent.started())).called(1);
  });
}
