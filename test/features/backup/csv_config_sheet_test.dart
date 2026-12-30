import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/presentation/widgets/csv_config_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('CsvConfigSheet preserves aliases/rules across modes and rejects invalid JSON', (
    tester,
  ) async {
    CsvImportConfig? saved;
    final initial = CsvImportConfig.sampleTemplate();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                saved = await showModalBottomSheet<CsvImportConfig>(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => CsvConfigSheet(initialConfig: initial),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    // Switch to JSON mode.
    await tester.tap(find.text('backup.import_config_json_mode'));
    await tester.pumpAndSettle();
    expect(find.text('backup.import_config_export_json'), findsOneWidget);

    // Inject invalid JSON (unknown key) -> blocked on switching back.
    final jsonField = find.byType(TextField);
    final validJson = tester.widget<TextField>(jsonField).controller!.text;
    await tester.enterText(
      jsonField,
      '{"columns":{"type":"type","date":"date","amount":"amount"},"bad_key":1}',
    );
    await tester.tap(find.text('backup.import_config_simple_mode'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Unknown config key'), findsOneWidget);
    expect(find.text('backup.import_config_export_json'), findsOneWidget);

    // Restore valid JSON -> round-trips back to Guided and saves intact.
    await tester.enterText(jsonField, validJson);
    await tester.tap(find.text('backup.import_config_simple_mode'));
    await tester.pumpAndSettle();
    expect(find.text('backup.import_config_json_mode'), findsOneWidget);

    await tester.tap(find.text('common.save'));
    await tester.pumpAndSettle();

    expect(saved, isNotNull);
    expect(saved!.expenseCategoryAliases['Dining'], 'Food');
    expect(saved!.rules, hasLength(1));
    expect(saved!.rules.first.when.notesContainsAny, <String>['refund']);
  });
}
