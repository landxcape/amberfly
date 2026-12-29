import 'dart:async';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/presentation/widgets/home_sections.dart';
import 'package:amberfly/features/transactions/presentation/widgets/period_header_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'PeriodHeaderBar tracks header continuously across pull-to-refresh and pins at topInset',
    (tester) async {
      const topInset = 48.0;
      const headerHeight = 60.0;
      final refreshCompleter = Completer<void>();
      final now = DateTime.now();
      final txs = List<TransactionEntity>.generate(
        20,
        (i) => TransactionEntity(
          localId: 'tx-$i',
          externalId: 'ext-$i',
          type: TransactionTypes.withdrawal,
          date: DateTime(now.year, now.month, now.day - (i ~/ 4), 12),
          amountMinor: 1000 + i,
          currencyCode: 'USD',
          currencySymbol: r'$',
          categoryName: 'Item $i',
          description: 'Desc $i',
          sourceName: 'Checking',
          syncState: SyncStates.synced,
          createdAt: now,
          updatedAt: now,
        ),
      );
      final period = PeriodRange.forMode(PeriodMode.monthly, now);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(412, 915),
              padding: EdgeInsets.only(top: topInset),
            ),
            child: Scaffold(
              body: RecordsContent(
                header: const SizedBox(
                  key: ValueKey<String>('records-header'),
                  height: headerHeight,
                ),
                summary: const LedgerSummary(
                  currencyCode: 'USD',
                  currencySymbol: r'$',
                ),
                period: period,
                loadedPeriod: period,
                swapDirection: 0,
                periodExpenseMinor: 2500,
                periodIncomeMinor: 5000,
                carryOverMinor: 0,
                showTotal: true,
                carryOver: false,
                hideBalances: false,
                transactions: txs,
                hasMore: false,
                isLoadingMore: false,
                onPreviousPeriod: () {},
                onNextPeriod: () {},
                onPeriodTap: () {},
                onJumpToCurrent: () {},
                onOpenDisplayOptions: () {},
                onRefresh: () => refreshCompleter.future,
                onRowTap: (_) {},
                onLoadMore: () {},
                onAddTransaction: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final headerFinder = find.byKey(const ValueKey<String>('records-header'));
      final barFinder = find.byType(PeriodHeaderBar);

      void expectBarAttachedToHeader() {
        // PeriodHeaderBar has 8dp top padding inside its sliver.
        expect(
          tester.getTopLeft(barFinder).dy - tester.getBottomLeft(headerFinder).dy,
          closeTo(8.0, 0.5),
        );
      }

      // 1. At rest.
      expect(tester.getTopLeft(headerFinder).dy, closeTo(topInset, 0.5));
      expectBarAttachedToHeader();

      // 2. Drag past trigger distance (96dp) in small steps — bar never jumps relative to header.
      final gesture = await tester.startGesture(const Offset(200, 400));
      for (var i = 0; i < 12; i++) {
        await gesture.moveBy(const Offset(0, 20));
        await tester.pump(const Duration(milliseconds: 16));
        expectBarAttachedToHeader();
      }

      // 3. Hold while refresh activates (hasSliverLayoutExtent flips true during armed).
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expectBarAttachedToHeader();
      }

      // 4. Release and let it settle into RefreshIndicatorMode.refresh (48dp open).
      await gesture.up();
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expectBarAttachedToHeader();
      }

      // 5. Complete refresh and animate back to rest.
      refreshCompleter.complete();
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expectBarAttachedToHeader();
      }
      expect(tester.getTopLeft(headerFinder).dy, closeTo(topInset, 0.5));

      // 6. Scroll down past header — PeriodHeaderBar pins at topInset + 8dp padding.
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(barFinder).dy, closeTo(topInset + 8.0, 0.5));
      expect(tester.takeException(), isNull);
    },
  );
}
