import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/sync/domain/entities/sync_queue_item_entity.dart';
import 'package:amberfly/features/sync/domain/entities/sync_status_entity.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_queue_sheet.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockSyncBloc extends MockBloc<SyncEvent, SyncState> implements SyncBloc {}

List<SyncQueueItemEntity> _buildItems(int count) {
  final now = DateTime(2026, 12, 1, 10);
  return List<SyncQueueItemEntity>.generate(
    count,
    (index) => SyncQueueItemEntity(
      id: 'q-$index',
      entityType: SyncEntityTypes.transaction,
      entityLocalId: 'local-$index',
      operation: SyncStates.pendingCreate,
      status: index.isEven ? SyncQueueStatus.pending : SyncQueueStatus.failed,
      attempts: index + 1,
      createdAt: now,
      updatedAt: now,
      summary: 'Queue item $index coffee purchase',
      externalId: 'ext-$index',
      remoteId: index.isEven ? null : 'remote-$index',
      lastStatusCode: index.isEven ? null : 500,
      lastError: index.isEven ? null : 'Server timeout while syncing record',
    ),
  );
}

void main() {
  testWidgets('FloatingGrainSheet respects non-zero MediaQuery.padding.top', (
    tester,
  ) async {
    const topInset = 52.0;
    const bottomInset = 24.0;
    const viewport = Size(390, 844);
    tester.view.physicalSize = viewport;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const MediaQuery(
          data: MediaQueryData(
            size: viewport,
            padding: EdgeInsets.only(top: topInset, bottom: bottomInset),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FloatingGrainSheet(
              child: SizedBox(height: 1200, width: double.infinity),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final rect = tester.getRect(find.byType(ClipRSuperellipse));
    expect(rect.top, equals(topInset + AppSpacing.s12));
    expect(rect.bottom, equals(viewport.height - (AppSpacing.s16 + bottomInset)));
    expect(tester.takeException(), isNull);
  });

  group('SyncQueueSheet', () {
    late _MockSyncBloc syncBloc;

    setUp(() {
      syncBloc = _MockSyncBloc();
    });

    Future<void> openSheet(
      WidgetTester tester, {
      required Size size,
      required double textScale,
      required List<SyncQueueItemEntity> items,
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      const status = SyncStatusEntity(
        isOnline: true,
        isSyncing: false,
        pendingCount: 9,
        failedCount: 9,
        pendingCreates: 18,
      );
      when(() => syncBloc.state).thenReturn(
        SyncState.loaded(status: status, items: items),
      );

      late BuildContext rootContext;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
              padding: const EdgeInsets.only(top: 40, bottom: 16),
            ),
            child: child!,
          ),
          home: Scaffold(
            body: Builder(
              builder: (context) {
                rootContext = context;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      SyncQueueSheet.show(rootContext, bloc: syncBloc);
      await tester.pumpAndSettle();
    }

    for (final textScale in <double>[1.0, 2.0]) {
      testWidgets('renders 0 items without overflow at ${textScale}x text scale', (
        tester,
      ) async {
        await openSheet(
          tester,
          size: const Size(360, 640),
          textScale: textScale,
          items: const <SyncQueueItemEntity>[],
        );

        final emptyTitle = find.text('sync.empty_title');
        final scrollView = find.byType(CustomScrollView);
        expect(scrollView, findsOneWidget);
        if (emptyTitle.evaluate().isEmpty) {
          await tester.scrollUntilVisible(
            emptyTitle,
            200,
            maxScrolls: 30,
            scrollable: find
                .descendant(of: scrollView, matching: find.byType(Scrollable))
                .first,
          );
          await tester.pumpAndSettle();
        }
        expect(emptyTitle, findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('scrolls 18 items smoothly without overflow at ${textScale}x text scale', (
        tester,
      ) async {
        await openSheet(
          tester,
          size: const Size(360, 740),
          textScale: textScale,
          items: _buildItems(18),
        );

        final sheetTop = tester.getTopLeft(find.byType(ClipRSuperellipse)).dy;
        expect(sheetTop, greaterThanOrEqualTo(40 + AppSpacing.s12));

        final lastItem = find.text('Queue item 17 coffee purchase');
        await tester.scrollUntilVisible(
          lastItem,
          500,
          maxScrolls: 150,
          scrollable: find
              .descendant(
                of: find.byType(CustomScrollView),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        await tester.pumpAndSettle();

        expect(lastItem, findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
