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

  Widget buildSubject({
    Size? surfaceSize,
    TextScaler textScaler = TextScaler.noScaling,
  }) {
    return MaterialApp(
      theme: AppTheme.darkFor('nordic'),
      home: MediaQuery(
        data: MediaQueryData(
          size: surfaceSize ?? const Size(800, 600),
          textScaler: textScaler,
        ),
        child: MultiBlocProvider(
          providers: [
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
            BlocProvider<SyncBloc>.value(value: syncBloc),
          ],
          child: const MoreScreen(),
        ),
      ),
    );
  }

  testWidgets(
      'MoreScreen renders redesigned IA, hides duplicates, and dispatches sync actions',
      (tester) async {
    const settings = SettingsEntity(
      themePreset: 'nordic',
      isConfigured: true,
      serverUrl: 'http://firefly.local',
      allowInsecureHttp: true,
      serverVersion: '6.7.8',
    );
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
    expect(find.text('more.manage_section'), findsOneWidget);
    expect(find.text('more.server_section'), findsOneWidget);
    expect(find.text('more.about_section'), findsOneWidget);
    expect(find.text('settings.connection_item'), findsOneWidget);
    expect(find.text('http://firefly.local · HTTP'), findsOneWidget);
    expect(find.text('sync.diff_summary'), findsOneWidget);
    expect(find.text('sync.title (2)'), findsOneWidget);
    expect(find.text('more.backups_open'), findsOneWidget);
    expect(find.text('categories.title'), findsOneWidget);
    expect(find.text('more.categories_subtitle'), findsOneWidget);
    expect(find.text('settings.installed_version'), findsOneWidget);
    expect(find.text('settings.last_sync_label'), findsNothing);
    expect(find.text('more.server_health'), findsNothing);
    expect(find.text('connection.insecure_http_label'), findsNothing);

    await tester.tap(find.text('sync.sync_all'));
    verify(() => syncBloc.add(const SyncEvent.syncRequested())).called(1);

    await tester.tap(find.text('sync.full_sync'));
    verify(() => syncBloc.add(const SyncEvent.fullSyncRequested())).called(1);
  });

  testWidgets('MoreScreen shows no overflow at 360px width and 2.0x text scale',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const settings = SettingsEntity(
      themePreset: 'nordic',
      isConfigured: true,
      serverUrl: 'https://firefly.very-long-hostname.example.com/api',
      serverVersion: '6.7.8-alpha.1',
      primaryCurrencyCode: 'USD',
      primaryCurrencySymbol: r'$',
    );
    const syncStatus = SyncStatusEntity(
      isOnline: true,
      isSyncing: false,
      pendingCount: 2,
      failedCount: 1,
      pendingCreates: 1,
      pendingUpdates: 1,
      pendingDeletes: 1,
    );

    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.loaded(settings));
    when(() => syncBloc.state).thenReturn(
      const SyncState.loaded(
        status: syncStatus,
        items: <SyncQueueItemEntity>[],
      ),
    );

    await tester.pumpWidget(
      buildSubject(
        surfaceSize: const Size(360, 800),
        textScaler: const TextScaler.linear(2.0),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('sync.title (3)'), findsOneWidget);
    expect(tester.takeException(), isNull);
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
