import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/backup/domain/entities/backup_summary_entity.dart';
import 'package:amberfly/features/backup/presentation/widgets/backup_summary_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const summary = BackupSummaryEntity(
    transactionCount: 120,
    accountCount: 5,
    categoryCount: 14,
    pendingSyncCount: 2,
  );

  Future<void> pumpCard(
    WidgetTester tester, {
    required double width,
    double textScale = 1.0,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                child: const BackupSummaryCard(summary: summary),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Finder metric(String label) => find.byWidgetPredicate(
        (widget) => widget is Semantics && widget.properties.label == label,
      );

  testWidgets('BackupSummaryCard lays out metrics in a 2x2 grid by default', (
    tester,
  ) async {
    await pumpCard(tester, width: 360);

    final tx = metric('backup.transactions_count: 120');
    final acct = metric('backup.accounts_count: 5');
    final cat = metric('backup.categories_count: 14');
    final pending = metric('backup.pending_sync_count: 2');

    expect(tester.getTopLeft(tx).dy, tester.getTopLeft(acct).dy);
    expect(tester.getTopLeft(cat).dy, tester.getTopLeft(pending).dy);
    expect(tester.getTopLeft(cat).dy, greaterThan(tester.getBottomLeft(tx).dy));
    expect(tester.getSize(tx).width, tester.getSize(acct).width);
    expect(tester.getSize(cat).width, tester.getSize(pending).width);
  });

  testWidgets('BackupSummaryCard stacks metrics when narrow', (tester) async {
    await pumpCard(tester, width: 240);

    final tx = metric('backup.transactions_count: 120');
    final acct = metric('backup.accounts_count: 5');
    final cat = metric('backup.categories_count: 14');
    final pending = metric('backup.pending_sync_count: 2');

    expect(tester.getTopLeft(acct).dy, greaterThan(tester.getBottomLeft(tx).dy));
    expect(tester.getTopLeft(cat).dy, greaterThan(tester.getBottomLeft(acct).dy));
    expect(tester.getTopLeft(pending).dy, greaterThan(tester.getBottomLeft(cat).dy));
  });

  testWidgets('BackupSummaryCard stacks metrics at large text scale', (
    tester,
  ) async {
    await pumpCard(tester, width: 360, textScale: 1.5);

    final tx = metric('backup.transactions_count: 120');
    final acct = metric('backup.accounts_count: 5');
    final cat = metric('backup.categories_count: 14');
    final pending = metric('backup.pending_sync_count: 2');

    expect(tester.getTopLeft(acct).dy, greaterThan(tester.getBottomLeft(tx).dy));
    expect(tester.getTopLeft(cat).dy, greaterThan(tester.getBottomLeft(acct).dy));
    expect(tester.getTopLeft(pending).dy, greaterThan(tester.getBottomLeft(cat).dy));
  });
}
