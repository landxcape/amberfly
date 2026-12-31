import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/presentation/widgets/editor_extras_sheets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const piggyBanks = <EditorPiggyBankOption>[
    EditorPiggyBankOption(
      id: 'pb-1',
      name: 'Emergency Fund',
      currentAmountMinor: 125000,
      currencySymbol: r'$',
    ),
    EditorPiggyBankOption(
      id: 'pb-2',
      name: 'Japan Trip',
      currentAmountMinor: 50000,
      currencySymbol: r'$',
    ),
  ];

  const currencies = <EditorCurrencyOption>[
    EditorCurrencyOption(id: 'c-1', code: 'USD', symbol: r'$'),
    EditorCurrencyOption(id: 'c-2', code: 'EUR', symbol: '€'),
    EditorCurrencyOption(id: 'c-3', code: 'JPY', symbol: '¥', decimalPlaces: 0),
  ];

  group('PiggyBankPickerSheet', () {
    testWidgets('shows options, marks selected, and returns tapped piggy bank',
        (tester) async {
      PiggyBankPickerResult? result;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkFor('nordic'),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await PiggyBankPickerSheet.show(
                    context,
                    piggyBanks: piggyBanks,
                    selectedId: 'pb-1',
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

      expect(find.text('Emergency Fund'), findsOneWidget);
      expect(find.text('Japan Trip'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(find.text('common.clear'), findsOneWidget);

      await tester.tap(find.text('Japan Trip'));
      await tester.pumpAndSettle();

      expect(result?.id, 'pb-2');
      expect(result?.name, 'Japan Trip');
    });

    testWidgets('clear button returns empty result and hides when unselected',
        (tester) async {
      PiggyBankPickerResult? result;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkFor('nordic'),
          home: Scaffold(
            body: Builder(
              builder: (context) => Column(
                children: [
                  TextButton(
                    onPressed: () async {
                      result = await PiggyBankPickerSheet.show(
                        context,
                        piggyBanks: piggyBanks,
                      );
                    },
                    child: const Text('OpenUnselected'),
                  ),
                  TextButton(
                    onPressed: () async {
                      result = await PiggyBankPickerSheet.show(
                        context,
                        piggyBanks: piggyBanks,
                        selectedId: 'pb-1',
                      );
                    },
                    child: const Text('OpenSelected'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('OpenUnselected'));
      await tester.pumpAndSettle();
      expect(find.text('common.clear'), findsNothing);

      Navigator.of(tester.element(find.byType(PiggyBankPickerSheet))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.text('OpenSelected'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('common.clear'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result?.id, isNull);
      expect(result?.name, isNull);
    });
  });

  group('ForeignCurrencySheet', () {
    testWidgets('excludes primary currency and returns parsed foreign amount',
        (tester) async {
      ForeignCurrencyResult? result;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkFor('nordic'),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await ForeignCurrencySheet.show(
                    context,
                    currencies: currencies,
                    primaryCurrencyCode: 'USD',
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

      expect(find.text(r'USD $'), findsNothing);
      expect(find.text('EUR €'), findsOneWidget);
      expect(find.text('JPY ¥'), findsOneWidget);

      await tester.tap(find.text('JPY ¥'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '1500');
      await tester.tap(find.text('common.save'));
      await tester.pumpAndSettle();

      expect(result?.currencyCode, 'JPY');
      expect(result?.currencySymbol, '¥');
      expect(result?.decimalPlaces, 0);
      expect(result?.amountMinor, 1500);
    });

    testWidgets('clear button returns empty ForeignCurrencyResult',
        (tester) async {
      ForeignCurrencyResult? result;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkFor('nordic'),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async {
                  result = await ForeignCurrencySheet.show(
                    context,
                    currencies: currencies,
                    primaryCurrencyCode: 'USD',
                    initialCode: 'EUR',
                    initialAmountMinor: 4250,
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

      expect(find.text('42.50'), findsOneWidget);
      await tester.tap(find.text('common.clear'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result?.amountMinor, isNull);
      expect(result?.currencyCode, isNull);
    });

    testWidgets('uses single keyboard inset, scrolls safely, and rejects over-limit amount',
        (tester) async {
      tester.view.physicalSize = const Size(412, 640);
      tester.view.devicePixelRatio = 1.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetViewInsets);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkFor('nordic'),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => ForeignCurrencySheet.show(
                  context,
                  currencies: currencies,
                  primaryCurrencyCode: 'USD',
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // No double keyboard inset wrapper directly around FloatingGrainSheet.
      final outerPadding = find.ancestor(
        of: find.byType(ForeignCurrencySheet),
        matching: find.byWidgetPredicate(
          (w) =>
              w is Padding &&
              w.padding == const EdgeInsets.only(bottom: 300),
        ),
      );
      expect(outerPadding, findsNothing);
      expect(
        find.descendant(
          of: find.byType(ForeignCurrencySheet),
          matching: find.byType(SingleChildScrollView),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);

      await tester.enterText(find.byType(TextField), '10019092020.00');
      await tester.tap(find.text('common.save'));
      await tester.pumpAndSettle();

      expect(find.text('transactions.amount_too_large'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
