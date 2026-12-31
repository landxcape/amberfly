import 'dart:async';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/create_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_editor_defaults_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_ledger_summary_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_prior_net_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transaction_by_id_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/update_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_bloc.dart';
import 'package:amberfly/features/transactions/presentation/screens/home_screen.dart';
import 'package:amberfly/features/transactions/presentation/screens/search_screen.dart';
import 'package:amberfly/features/transactions/presentation/screens/transaction_editor_screen.dart';
import 'package:amberfly/features/transactions/presentation/widgets/calculator_keypad.dart';
import 'package:amberfly/features/transactions/presentation/widgets/editor_sections.dart';
import 'package:amberfly/features/transactions/presentation/widgets/period_header_bar.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetTransactions extends Mock implements GetTransactionsUseCase {}

class _MockGetTransactionById extends Mock
    implements GetTransactionByIdUseCase {}

class _MockCreateTransaction extends Mock implements CreateTransactionUseCase {}

class _MockUpdateTransaction extends Mock implements UpdateTransactionUseCase {}

class _MockDeleteTransaction extends Mock implements DeleteTransactionUseCase {}

class _MockRestoreTransaction extends Mock
    implements RestoreTransactionUseCase {}

class _MockGetEditorDefaults extends Mock implements GetEditorDefaultsUseCase {}

class _MockGetLedgerSummary extends Mock implements GetLedgerSummaryUseCase {}

class _MockGetPriorNet extends Mock implements GetPriorNetUseCase {}

class _MockTransactionsRepository extends Mock
    implements TransactionsRepository {}

void main() {
  late _MockGetTransactions getTransactions;
  late _MockGetTransactionById getTransactionById;
  late _MockCreateTransaction createTransaction;
  late _MockUpdateTransaction updateTransaction;
  late _MockDeleteTransaction deleteTransaction;
  late _MockRestoreTransaction restoreTransaction;
  late _MockGetEditorDefaults getEditorDefaults;
  late _MockGetLedgerSummary getLedgerSummary;
  late _MockGetPriorNet getPriorNet;
  late _MockTransactionsRepository transactionsRepository;

  final now = DateTime.now();
  final sampleTx = TransactionEntity(
    localId: 'tx-1',
    externalId: 'ext-1',
    type: TransactionTypes.withdrawal,
    date: DateTime(now.year, now.month, now.day, 12),
    amountMinor: 2500,
    currencyCode: 'USD',
    currencySymbol: r'$',
    categoryName: 'Groceries',
    description: 'Market run',
    sourceName: 'Checking',
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );

  const sampleSummary = LedgerSummary(
    totalNetWorthMinor: 150000,
    monthIncomeMinor: 200000,
    monthExpenseMinor: 2500,
    currencyCode: 'USD',
    currencySymbol: r'$',
  );

  const sampleDefaults = EditorDefaults(
    lastType: TransactionTypes.withdrawal,
    currencyCode: 'USD',
    currencySymbol: r'$',
    accounts: <EditorAccountOption>[],
    categories: <EditorCategoryOption>[],
    mruCategories: <EditorCategoryOption>[],
  );

  setUpAll(() {
    registerFallbackValue(const TransactionFilter());
  });

  setUp(() async {
    await sl.reset();
    getTransactions = _MockGetTransactions();
    getTransactionById = _MockGetTransactionById();
    createTransaction = _MockCreateTransaction();
    updateTransaction = _MockUpdateTransaction();
    deleteTransaction = _MockDeleteTransaction();
    restoreTransaction = _MockRestoreTransaction();
    getEditorDefaults = _MockGetEditorDefaults();
    getLedgerSummary = _MockGetLedgerSummary();
    getPriorNet = _MockGetPriorNet();
    transactionsRepository = _MockTransactionsRepository();

    when(() => transactionsRepository.getBudgets())
        .thenAnswer((_) async => const Right(<EditorBudgetOption>[]));
    when(() => transactionsRepository.getTags())
        .thenAnswer((_) async => const Right(<String>[]));
    when(() => getTransactions(filter: any(named: 'filter')))
        .thenAnswer((_) async => Right(<TransactionEntity>[sampleTx]));
    when(() => getLedgerSummary())
        .thenAnswer((_) async => const Right(sampleSummary));
    when(() => getPriorNet(any()))
        .thenAnswer((_) async => const Right(0));
    when(() => getEditorDefaults())
        .thenAnswer((_) async => const Right(sampleDefaults));

    sl
      ..registerSingleton<TransactionsRepository>(transactionsRepository)
      ..registerSingleton<GetTransactionsUseCase>(getTransactions)
      ..registerSingleton<GetLedgerSummaryUseCase>(getLedgerSummary)
      ..registerSingleton<GetPriorNetUseCase>(getPriorNet)
      ..registerSingleton<DeleteTransactionUseCase>(deleteTransaction)
      ..registerSingleton<RestoreTransactionUseCase>(restoreTransaction)
      ..registerFactory<TransactionsBloc>(
        () => TransactionsBloc(
          getTransactions,
          getTransactionById,
          createTransaction,
          updateTransaction,
          deleteTransaction,
          getEditorDefaults,
          getLedgerSummary,
        ),
      )
      ..registerFactory<RecordsBloc>(
        () => RecordsBloc(
          getTransactions,
          getLedgerSummary,
          getPriorNet,
          deleteTransaction,
          restoreTransaction,
        ),
      )
      ..registerFactory<SearchBloc>(
        () => SearchBloc(
          getTransactions,
          deleteTransaction,
          restoreTransaction,
          transactionsRepository: transactionsRepository,
        ),
      )
      ..registerFactory<TransactionEditorBloc>(
        () => TransactionEditorBloc(transactionsRepository),
      );
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets(
    'HomeScreen uses scrolling header, pinned sliver header, and PrivacyPreferencesScope',
    (tester) async {
      bool? toggledValue;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: StatefulBuilder(
            builder: (context, setState) {
              return PrivacyPreferencesScope(
                hideBalances: toggledValue ?? false,
                onChanged: (next) => setState(() => toggledValue = next),
                child: const HomeScreen(),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(CustomScrollView), findsOneWidget);
      final pinnedHeaders = tester
          .widgetList<SliverPersistentHeader>(
            find.byType(SliverPersistentHeader),
          )
          .where((h) => h.pinned);
      expect(pinnedHeaders, hasLength(1));
      expect(
        find.descendant(
          of: find.byType(CustomScrollView),
          matching: find.text('common.app_name'),
        ),
        findsOneWidget,
      );
      expect(find.text('home.total_net_worth'), findsNothing);
      expect(find.text('home.safe_spendable'), findsNothing);
      expect(find.text('Groceries'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byIcon(Icons.visibility_off_outlined));
      await tester.pumpAndSettle();

      expect(toggledValue, isTrue);
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'HomeScreen pins PeriodHeaderBar without Total Net Worth while transaction list scrolls',
    (tester) async {
      final manyTxs = List<TransactionEntity>.generate(
        25,
        (i) => TransactionEntity(
          localId: 'tx-$i',
          externalId: 'ext-$i',
          type: TransactionTypes.withdrawal,
          date: DateTime(now.year, now.month, now.day - (i ~/ 5), 12),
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
      when(() => getTransactions(filter: any(named: 'filter')))
          .thenAnswer((_) async => Right(manyTxs));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const HomeScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('home.total_net_worth'), findsNothing);
      final topInset =
          MediaQuery.paddingOf(tester.element(find.byType(HomeScreen))).top;
      final periodBarBefore =
          tester.getTopLeft(find.byType(PeriodHeaderBar)).dy;
      const expectedPinnedTop = AppSpacing.s8;
      expect(
        periodBarBefore,
        greaterThanOrEqualTo(
          topInset +
              AppSpacing.floatingHeaderHeight +
              AppSpacing.floatingHeaderTopMargin,
        ),
      );

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();

      expect(
        tester.getTopLeft(find.byType(PeriodHeaderBar)).dy,
        closeTo(topInset + expectedPinnedTop, 0.5),
      );

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -200));
      await tester.pumpAndSettle();

      expect(
        tester.getTopLeft(find.byType(PeriodHeaderBar)).dy,
        closeTo(topInset + expectedPinnedTop, 0.5),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'HomeScreen renders transfer rows cleanly without Total Net Worth or tag_roles_hint',
    (tester) async {
      final transferTx = TransactionEntity(
        localId: 'tx-transfer',
        externalId: 'ext-transfer',
        type: TransactionTypes.transfer,
        date: DateTime(now.year, now.month, now.day, 14),
        amountMinor: 50000,
        currencyCode: 'USD',
        currencySymbol: r'$',
        categoryName: 'Random Category',
        description: 'Transfer Checking to Savings',
        sourceName: 'Checking',
        destinationName: 'Savings',
        syncState: SyncStates.synced,
        createdAt: now,
        updatedAt: now,
      );
      when(() => getTransactions(filter: any(named: 'filter')))
          .thenAnswer((_) async => Right(<TransactionEntity>[transferTx]));
      when(() => getLedgerSummary()).thenAnswer(
        (_) async => const Right(
          LedgerSummary(
            totalNetWorthMinor: 0,
            currencyCode: 'USD',
            currencySymbol: r'$',
          ),
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const HomeScreen(),
        ),
      );
      await tester.pumpAndSettle();

      // Transfer row uses swap_horiz icon, crisp transfer label, no duplicate description
      expect(find.byIcon(Icons.swap_horiz_rounded), findsOneWidget);
      expect(find.text('transactions.transfer_label'), findsOneWidget);
      expect(find.text('Checking → Savings'), findsOneWidget);
      expect(find.textContaining('Transfer Checking to Savings'), findsNothing);
      expect(find.text('Random Category'), findsNothing);

      expect(find.text('home.total_net_worth'), findsNothing);
      expect(find.byIcon(Icons.swap_vert_rounded), findsNothing);
      expect(find.text('transactions.tag_roles_hint'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'SearchScreen forwards initial category and date filters immediately and shows chips',
    (tester) async {
      final start = DateTime(2026, 12, 1);
      final end = DateTime(2027, 1, 1);
      final matchedTx = TransactionEntity(
        localId: 'tx-cat',
        externalId: 'ext-cat',
        type: TransactionTypes.withdrawal,
        date: DateTime(2026, 12, 10, 9),
        amountMinor: 1500,
        currencyCode: 'USD',
        currencySymbol: r'$',
        categoryId: 'cat-food',
        categoryName: 'Food',
        description: 'Lunch',
        sourceName: 'Cash',
        syncState: SyncStates.synced,
        createdAt: now,
        updatedAt: now,
      );

      TransactionFilter? capturedFilter;
      when(() => getTransactions(filter: any(named: 'filter'))).thenAnswer(
        (invocation) async {
          capturedFilter = invocation.namedArguments[#filter] as TransactionFilter?;
          return Right(<TransactionEntity>[matchedTx]);
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: SearchScreen(
            initialCategoryId: 'cat-food',
            initialStartDate: start,
            initialEndDate: end,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(capturedFilter?.categoryId, 'cat-food');
      expect(capturedFilter?.startDate, start);
      expect(capturedFilter?.endDate, end);
      expect(find.byType(InputChip), findsNWidgets(2));
      expect(find.text('Food'), findsNWidgets(2)); // chip + result row
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'TransactionEditorScreen bounds CalculatorKeypad height and hides on IME',
    (tester) async {
      tester.view.physicalSize = const Size(412, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const TransactionEditorScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final keypadFinder = find.byType(CalculatorKeypad);
      expect(keypadFinder, findsOneWidget);
      final keypadHeight = tester.getSize(keypadFinder).height;
      expect(keypadHeight, inInclusiveRange(248.0, 320.0));
      expect(tester.takeException(), isNull);

      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();

      expect(keypadFinder, findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'SearchScreen ignores stale search response after _clearAll',
    (tester) async {
      final completer =
          Completer<Either<AppError, List<TransactionEntity>>>();
      when(() => getTransactions(filter: any(named: 'filter')))
          .thenAnswer((_) => completer.future);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const SearchScreen(initialCategoryId: 'cat-food'),
        ),
      );
      await tester.pump();

      await tester.tap(find.byIcon(Icons.close_rounded));
      await tester.pump();

      completer.complete(Right(<TransactionEntity>[sampleTx]));
      await tester.pumpAndSettle();

      expect(find.text('Groceries'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'SearchScreen forwards initialBudgetId and renders budget and unbudgeted chips',
    (tester) async {
      when(() => transactionsRepository.getBudgets()).thenAnswer(
        (_) async => const Right(<EditorBudgetOption>[
          EditorBudgetOption(id: 'b-groceries', name: 'Food Budget'),
        ]),
      );

      TransactionFilter? capturedFilter;
      when(() => getTransactions(filter: any(named: 'filter'))).thenAnswer(
        (invocation) async {
          capturedFilter =
              invocation.namedArguments[#filter] as TransactionFilter?;
          return Right(<TransactionEntity>[sampleTx]);
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const SearchScreen(initialBudgetId: 'b-groceries'),
        ),
      );
      await tester.pumpAndSettle();

      expect(capturedFilter?.budgetId, 'b-groceries');
      expect(find.text('Food Budget'), findsOneWidget);
      expect(find.text('transactions.unbudgeted'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'TransactionEditorScreen hides budget picker without budgets and shows for withdrawals when present',
    (tester) async {
      tester.view.physicalSize = const Size(412, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const TransactionEditorScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('transactions.budget_picker_btn'), findsNothing);

      when(() => transactionsRepository.getBudgets()).thenAnswer(
        (_) async => const Right(<EditorBudgetOption>[
          EditorBudgetOption(id: 'b-1', name: 'Food Budget'),
        ]),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const TransactionEditorScreen(key: ValueKey<String>('with-budgets')),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('transactions.budget_picker_btn'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('transactions.income_upper'));
      await tester.pumpAndSettle();
      expect(find.text('transactions.budget_picker_btn'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'TransactionEditorScreen shows description with split hint and counterparty chips in split mode',
    (tester) async {
      tester.view.physicalSize = const Size(412, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      when(() => getEditorDefaults()).thenAnswer(
        (_) async => const Right(
          EditorDefaults(
            lastType: TransactionTypes.withdrawal,
            lastSourceId: 'acc-1',
            currencyCode: 'USD',
            currencySymbol: r'$',
            accounts: <EditorAccountOption>[
              EditorAccountOption(
                id: 'acc-1',
                name: 'Checking',
                type: FireflyAccountTypes.asset,
                currencyCode: 'USD',
                currencySymbol: r'$',
              ),
            ],
            categories: <EditorCategoryOption>[],
            mruCategories: <EditorCategoryOption>[],
            expenseCounterparties: <String>['Corner Market'],
          ),
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const TransactionEditorScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('transactions.add_split'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('transactions.description_label'));
      await tester.pumpAndSettle();

      expect(find.byType(EditorDescriptionField), findsOneWidget);
      expect(find.text('transactions.description_hint_split'), findsOneWidget);
      expect(find.text('Corner Market'), findsOneWidget);

      final notesField = tester.widget<TextField>(
        find.descendant(
          of: find.byType(EditorNotesField),
          matching: find.byType(TextField),
        ),
      );
      expect(notesField.keyboardType, TextInputType.multiline);
      expect(notesField.textInputAction, TextInputAction.newline);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'TransactionEditorScreen hides keypad cleanly on short landscape viewport without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const TransactionEditorScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(CalculatorKeypad), findsNothing);
      expect(find.byType(EditorDateTimeStrip), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'EditorDescriptionField keeps pasted text over 1000 chars and shows error',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: EditorDescriptionField(
              controller: controller,
              enabled: true,
              onChanged: (_) {},
            ),
          ),
        ),
      );

      final overLimit = 'x' * 1005;
      await tester.enterText(find.byType(TextField), overLimit);
      await tester.pumpAndSettle();

      expect(controller.text.length, 1005);
      expect(find.text('transactions.description_too_long'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
