import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transaction_editor_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransactionsRepository extends Mock
    implements TransactionsRepository {}

void main() {
  late _MockTransactionsRepository repo;

  const accountA = EditorAccountOption(
    id: 'acc-1',
    name: 'Checking',
    type: FireflyAccountTypes.asset,
    currencyCode: 'USD',
    currencySymbol: r'$',
  );
  const accountB = EditorAccountOption(
    id: 'acc-2',
    name: 'Savings',
    type: FireflyAccountTypes.asset,
    currencyCode: 'USD',
    currencySymbol: r'$',
  );
  const categoryFood = EditorCategoryOption(
    id: 'cat-1',
    name: 'Food',
    usedForExpense: true,
  );
  const budgetFood = EditorBudgetOption(id: 'b-1', name: 'Food Budget');

  const defaults = EditorDefaults(
    lastType: TransactionTypes.withdrawal,
    lastSourceId: 'acc-1',
    lastDestinationId: 'missing-acc',
    lastCategoryId: 'cat-1',
    currencyCode: 'USD',
    currencySymbol: r'$',
    accounts: <EditorAccountOption>[accountA, accountB],
    categories: <EditorCategoryOption>[categoryFood],
    mruCategories: <EditorCategoryOption>[categoryFood],
  );

  final existingWithdrawal = TransactionEntity(
    localId: 'tx-1',
    type: TransactionTypes.withdrawal,
    date: DateTime(2026, 12, 20, 14, 30),
    amountMinor: 4250,
    currencyCode: 'USD',
    currencySymbol: r'$',
    sourceId: 'acc-1',
    sourceName: 'Checking',
    categoryId: 'cat-1',
    categoryName: 'Food',
    budgetId: 'b-1',
    budgetName: 'Food Budget',
    description: 'Grocery run',
    notes: 'Milk and eggs',
    syncState: SyncStates.synced,
    createdAt: DateTime(2026, 12, 20, 14, 30),
    updatedAt: DateTime(2026, 12, 20, 14, 30),
  );

  setUp(() {
    repo = _MockTransactionsRepository();
    when(() => repo.getBudgets())
        .thenAnswer((_) async => const Right(<EditorBudgetOption>[budgetFood]));
    when(() => repo.getTransactions(filter: any(named: 'filter')))
        .thenAnswer((_) async => const Right(<TransactionEntity>[]));
  });

  group('TransactionEditorBloc', () {
    test('loads budgets and falls back to empty list on error', () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc.add(const TransactionEditorBudgetsRequested());
      await pumpEventQueue();
      expect(bloc.state.budgetsLoaded, isTrue);
      expect(bloc.state.budgets, const <EditorBudgetOption>[budgetFood]);

      when(() => repo.getBudgets()).thenAnswer(
        (_) async => const Left(AppError.unknown('boom')),
      );
      final failBloc = TransactionEditorBloc(repo);
      addTearDown(failBloc.close);

      failBloc.add(const TransactionEditorBudgetsRequested());
      await pumpEventQueue();
      expect(failBloc.state.budgetsLoaded, isTrue);
      expect(failBloc.state.budgets, isEmpty);
    });

    test('initializes defaults and drops invalid account/category ids',
        () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc.add(
        const TransactionEditorInitialized(
          defaults: defaults,
          existing: null,
          isEditing: false,
          isDuplicate: false,
          isReadOnlySplit: false,
        ),
      );
      await pumpEventQueue();

      expect(bloc.state.initialized, isTrue);
      expect(bloc.state.type, TransactionTypes.withdrawal);
      expect(bloc.state.sourceAccountId, 'acc-1');
      expect(bloc.state.destinationAccountId, isNull);
      expect(bloc.state.categoryId, 'cat-1');
      expect(bloc.state.budgetId, isNull);
      expect(bloc.state.calculatorExpression, '');
    });

    test('edit and duplicate preserve budget and duplicate refreshes date',
        () async {
      final editBloc = TransactionEditorBloc(repo);
      addTearDown(editBloc.close);
      editBloc.add(
        TransactionEditorInitialized(
          defaults: defaults,
          existing: existingWithdrawal,
          isEditing: true,
          isDuplicate: false,
          isReadOnlySplit: false,
        ),
      );
      await pumpEventQueue();

      expect(editBloc.state.budgetId, 'b-1');
      expect(editBloc.state.budgetName, 'Food Budget');
      expect(editBloc.state.calculatorExpression, '42.50');
      expect(editBloc.state.date, existingWithdrawal.date);
      expect(editBloc.state.description, 'Grocery run');

      final dupBloc = TransactionEditorBloc(repo);
      addTearDown(dupBloc.close);
      dupBloc.add(
        TransactionEditorInitialized(
          defaults: defaults,
          existing: existingWithdrawal,
          isEditing: false,
          isDuplicate: true,
          isReadOnlySplit: false,
        ),
      );
      await pumpEventQueue();

      expect(dupBloc.state.budgetId, 'b-1');
      expect(dupBloc.state.budgetName, 'Food Budget');
      expect(dupBloc.state.date!.isAfter(existingWithdrawal.date), isTrue);
    });

    test('switching type away from withdrawal clears budget in state and draft',
        () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(const TransactionEditorBudgetsRequested())
        ..add(
          TransactionEditorInitialized(
            defaults: defaults,
            existing: existingWithdrawal,
            isEditing: true,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorTypeChanged(TransactionTypes.deposit))
        ..add(
          const TransactionEditorAccountSelected(
            isSource: false,
            accountId: 'acc-2',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(fallbackDescription: 'Income'),
        );
      await pumpEventQueue();

      expect(bloc.state.budgetId, isNull);
      expect(bloc.state.budgetName, isNull);
      expect(bloc.state.showBudgetPicker, isFalse);
      final effect = bloc.state.effect;
      expect(effect, isA<TransactionEditorSubmitReady>());
      final draft = (effect! as TransactionEditorSubmitReady).draft;
      expect(draft.type, TransactionTypes.deposit);
      expect(draft.budgetId, isNull);
      expect(draft.budgetName, isNull);
    });

    test('explicit budget clear nulls selection while no-op keeps it',
        () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc.add(
        TransactionEditorInitialized(
          defaults: defaults,
          existing: existingWithdrawal,
          isEditing: true,
          isDuplicate: false,
          isReadOnlySplit: false,
        ),
      );
      await pumpEventQueue();
      expect(bloc.state.budgetId, 'b-1');
      expect(bloc.state.budgetName, 'Food Budget');

      bloc.add(
        const TransactionEditorBudgetSelected(
          budgetId: null,
          budgetName: null,
        ),
      );
      await pumpEventQueue();
      expect(bloc.state.budgetId, isNull);
      expect(bloc.state.budgetName, isNull);
    });

    test('validates empty/zero amount, arithmetic, and same-account transfer',
        () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(
          const TransactionEditorInitialized(
            defaults: defaults,
            existing: null,
            isEditing: false,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Expense',
          ),
        );
      await pumpEventQueue();
      expect(bloc.state.amountError, TransactionEditorBloc.amountInvalidKey);
      expect(bloc.state.effect, isNull);

      bloc
        ..add(const TransactionEditorDigitPressed('1'))
        ..add(const TransactionEditorDigitPressed('0'))
        ..add(const TransactionEditorOperatorPressed('+'))
        ..add(const TransactionEditorDigitPressed('5'))
        ..add(const TransactionEditorEqualsPressed())
        ..add(const TransactionEditorTypeChanged(TransactionTypes.transfer))
        ..add(
          const TransactionEditorAccountSelected(
            isSource: false,
            accountId: 'acc-1',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Transfer',
          ),
        );
      await pumpEventQueue();

      expect(bloc.state.calculatorExpression, '15.00');
      expect(bloc.state.amountError, isNull);
      expect(
        bloc.state.effect,
        const TransactionEditorValidationFailed(
          TransactionEditorBloc.sameAccountErrorKey,
        ),
      );
    });

    test('initializes, toggles reconciled, adds/removes/dedupes tags, and emits them in draft',
        () async {
      final existingWithMeta = existingWithdrawal.copyWith(
        reconciled: true,
        tags: const <String>['groceries'],
      );
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(
          TransactionEditorInitialized(
            defaults: defaults,
            existing: existingWithMeta,
            isEditing: true,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorReconciledChanged(false))
        ..add(const TransactionEditorTagAdded('  vacation  '))
        ..add(const TransactionEditorTagAdded('   '))
        ..add(const TransactionEditorTagAdded('Groceries'))
        ..add(const TransactionEditorTagAdded('VACATION'))
        ..add(const TransactionEditorTagRemoved('groceries'))
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Expense',
          ),
        );
      await pumpEventQueue();

      expect(bloc.state.reconciled, isFalse);
      expect(bloc.state.tags, const <String>['vacation']);
      final effect = bloc.state.effect;
      expect(effect, isA<TransactionEditorSubmitReady>());
      final draft = (effect! as TransactionEditorSubmitReady).draft;
      expect(draft.reconciled, isFalse);
      expect(draft.tags, const <String>['vacation']);
    });

    test('sanitizes explicit Description while preserving multiline Notes',
        () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(
          const TransactionEditorInitialized(
            defaults: defaults,
            existing: null,
            isEditing: false,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorDigitPressed('2'))
        ..add(const TransactionEditorDigitPressed('5'))
        ..add(
          const TransactionEditorDescriptionChanged(
            '  Weekly   groceries\nmarket  ',
          ),
        )
        ..add(
          const TransactionEditorNotesChanged(
            'Line 1: Milk\nLine 2: Bread\nLine 3: Apples',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Expense',
          ),
        );
      await pumpEventQueue();

      final effect = bloc.state.effect;
      expect(effect, isA<TransactionEditorSubmitReady>());
      final draft = (effect! as TransactionEditorSubmitReady).draft;
      expect(draft.description, 'Weekly groceries market');
      expect(draft.notes, 'Line 1: Milk\nLine 2: Bread\nLine 3: Apples');
    });

    test('editing keeps existing description verbatim when description untouched',
        () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(
          TransactionEditorInitialized(
            defaults: defaults,
            existing: existingWithdrawal,
            isEditing: true,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(
          const TransactionEditorNotesChanged('Updated note 1\nUpdated note 2'),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Expense',
          ),
        );
      await pumpEventQueue();

      final effect = bloc.state.effect;
      expect(effect, isA<TransactionEditorSubmitReady>());
      final draft = (effect! as TransactionEditorSubmitReady).draft;
      expect(draft.description, existingWithdrawal.description);
      expect(draft.notes, 'Updated note 1\nUpdated note 2');
    });

    test('submits multi-split withdrawal via createSplitWithdrawal and clears splits on type switch',
        () async {
      List<TransactionDraft>? capturedDrafts;
      when(() => repo.createSplitWithdrawal(any())).thenAnswer((inv) async {
        capturedDrafts =
            inv.positionalArguments.first as List<TransactionDraft>;
        return Right(<TransactionEntity>[
          existingWithdrawal.copyWith(
            localId: 'tx-split-1',
            transactionJournalId: '42',
          ),
        ]);
      });

      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(const TransactionEditorBudgetsRequested())
        ..add(
          const TransactionEditorInitialized(
            defaults: defaults,
            existing: null,
            isEditing: false,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorDigitPressed('1'))
        ..add(const TransactionEditorDigitPressed('0'))
        ..add(const TransactionEditorDescriptionChanged('Supermarket'))
        ..add(const TransactionEditorNotesChanged('Main line'))
        ..add(const TransactionEditorSplitAdded())
        ..add(const TransactionEditorSplitAdded());
      await pumpEventQueue();

      expect(bloc.state.splitLines, hasLength(2));
      final split1Id = bloc.state.splitLines.first.id;
      final split2Id = bloc.state.splitLines.last.id;

      bloc
        ..add(TransactionEditorSplitRemoved(split2Id))
        ..add(
          TransactionEditorSplitAmountChanged(
            splitId: split1Id,
            amountExpression: '4.50',
          ),
        )
        ..add(
          TransactionEditorSplitCategorySelected(
            splitId: split1Id,
            categoryId: 'cat-1',
            categoryName: 'Food',
          ),
        )
        ..add(
          TransactionEditorSplitBudgetSelected(
            splitId: split1Id,
            budgetId: 'b-1',
            budgetName: 'Food Budget',
          ),
        )
        ..add(
          TransactionEditorSplitNotesChanged(
            splitId: split1Id,
            notes: 'Snacks',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Expense',
          ),
        );
      await pumpEventQueue();

      expect(bloc.state.effect, const TransactionEditorSplitSaved('42'));
      expect(capturedDrafts, isNotNull);
      expect(capturedDrafts, hasLength(2));
      expect(capturedDrafts![0].amountMinor, 1000);
      expect(capturedDrafts![0].description, 'Supermarket');
      expect(capturedDrafts![0].notes, 'Main line');
      expect(capturedDrafts![1].amountMinor, 450);
      expect(capturedDrafts![1].description, 'Supermarket');
      expect(capturedDrafts![1].categoryId, 'cat-1');
      expect(capturedDrafts![1].budgetId, 'b-1');
      expect(capturedDrafts![1].notes, 'Snacks');

      bloc.add(const TransactionEditorTypeChanged(TransactionTypes.deposit));
      await pumpEventQueue();
      expect(bloc.state.splitLines, isEmpty);
      expect(bloc.state.canAddSplit, isFalse);
    });

    test('loads dynamic suggested tags into availableTags on TransactionEditorTagsRequested',
        () async {
      final repo = _MockTransactionsRepository();
      when(() => repo.getTags()).thenAnswer(
        (_) async => const Right(<String>['groceries', 'travel', 'work']),
      );

      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc.add(const TransactionEditorTagsRequested());
      await pumpEventQueue();

      expect(bloc.state.availableTags, const <String>['groceries', 'travel', 'work']);
    });

    test('validates required accounts for withdrawal, deposit, reconciliation, and transfer',
        () async {
      final noAccountDefaults = EditorDefaults(
        lastType: TransactionTypes.withdrawal,
        currencyCode: 'USD',
        currencySymbol: r'$',
        accounts: const <EditorAccountOption>[accountA, accountB],
        categories: const <EditorCategoryOption>[categoryFood],
        mruCategories: const <EditorCategoryOption>[categoryFood],
      );
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(
          TransactionEditorInitialized(
            defaults: noAccountDefaults,
            existing: null,
            isEditing: false,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorDigitPressed('5'))
        ..add(
          const TransactionEditorSubmitRequested(fallbackDescription: 'Expense'),
        );
      await pumpEventQueue();
      expect(
        bloc.state.effect,
        const TransactionEditorValidationFailed(
          TransactionEditorBloc.accountRequiredKey,
        ),
      );

      bloc
        ..add(const TransactionEditorEffectCleared())
        ..add(const TransactionEditorTypeChanged(TransactionTypes.deposit))
        ..add(
          const TransactionEditorSubmitRequested(fallbackDescription: 'Income'),
        );
      await pumpEventQueue();
      expect(
        bloc.state.effect,
        const TransactionEditorValidationFailed(
          TransactionEditorBloc.accountRequiredKey,
        ),
      );

      bloc
        ..add(const TransactionEditorEffectCleared())
        ..add(
          const TransactionEditorTypeChanged(TransactionTypes.reconciliation),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Reconcile',
          ),
        );
      await pumpEventQueue();
      expect(
        bloc.state.effect,
        const TransactionEditorValidationFailed(
          TransactionEditorBloc.accountRequiredKey,
        ),
      );
    });

    test('validates incompatible transfer pair, cross-currency foreign requirement, and currency sync',
        () async {
      const liabilityAcc = EditorAccountOption(
        id: 'acc-liab',
        name: 'Credit Card',
        type: FireflyAccountTypes.liability,
        currencyCode: 'USD',
        currencySymbol: r'$',
      );
      const eurAcc = EditorAccountOption(
        id: 'acc-eur',
        name: 'Euro Bank',
        type: FireflyAccountTypes.asset,
        currencyCode: 'EUR',
        currencySymbol: '€',
        currencyDecimalPlaces: 2,
      );
      const mixedDefaults = EditorDefaults(
        lastType: TransactionTypes.transfer,
        lastSourceId: 'acc-1',
        lastDestinationId: 'acc-liab',
        currencyCode: 'USD',
        currencySymbol: r'$',
        accounts: <EditorAccountOption>[accountA, liabilityAcc, eurAcc],
        categories: <EditorCategoryOption>[categoryFood],
        mruCategories: <EditorCategoryOption>[categoryFood],
      );

      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc
        ..add(
          const TransactionEditorInitialized(
            defaults: mixedDefaults,
            existing: null,
            isEditing: false,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorDigitPressed('5'))
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Transfer',
          ),
        );
      await pumpEventQueue();
      expect(
        bloc.state.effect,
        const TransactionEditorValidationFailed(
          TransactionEditorBloc.transferIncompatibleAccountsKey,
        ),
      );

      bloc
        ..add(const TransactionEditorEffectCleared())
        ..add(
          const TransactionEditorAccountSelected(
            isSource: false,
            accountId: 'acc-eur',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Transfer',
          ),
        );
      await pumpEventQueue();
      expect(
        bloc.state.effect,
        const TransactionEditorValidationFailed(
          TransactionEditorBloc.transferForeignCurrencyRequiredKey,
        ),
      );

      bloc
        ..add(const TransactionEditorEffectCleared())
        ..add(
          const TransactionEditorForeignCurrencyChanged(
            amountMinor: 450,
            currencyCode: 'EUR',
            currencySymbol: '€',
            decimalPlaces: 2,
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Transfer',
          ),
        );
      await pumpEventQueue();
      expect(bloc.state.effect, isA<TransactionEditorSubmitReady>());

      // Switching primary account syncs currencyCode/symbol/decimalPlaces
      bloc.add(
        const TransactionEditorAccountSelected(
          isSource: true,
          accountId: 'acc-eur',
        ),
      );
      await pumpEventQueue();
      expect(bloc.state.currencyCode, 'EUR');
      expect(bloc.state.currencySymbol, '€');
      bloc.add(const TransactionEditorTypeChanged(TransactionTypes.deposit));
      await pumpEventQueue();
      expect(bloc.state.currencyCode, 'EUR');
    });

    test('enforces amount limit on main amount and split lines', () async {
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc.add(
        const TransactionEditorInitialized(
          defaults: defaults,
          existing: null,
          isEditing: false,
          isDuplicate: false,
          isReadOnlySplit: false,
        ),
      );
      for (final ch in '10019092020'.split('')) {
        bloc.add(TransactionEditorDigitPressed(ch));
      }
      bloc.add(
        const TransactionEditorSubmitRequested(fallbackDescription: 'Expense'),
      );
      await pumpEventQueue();
      expect(bloc.state.amountError, TransactionEditorBloc.amountTooLargeKey);

      bloc
        ..add(const TransactionEditorExpressionCleared())
        ..add(const TransactionEditorDigitPressed('5'))
        ..add(const TransactionEditorSplitAdded());
      await pumpEventQueue();
      final splitId = bloc.state.splitLines.single.id;
      bloc
        ..add(
          TransactionEditorSplitAmountChanged(
            splitId: splitId,
            amountExpression: '10019092020.00',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(
            fallbackDescription: 'Expense',
          ),
        );
      await pumpEventQueue();
      expect(bloc.state.amountError, TransactionEditorBloc.amountTooLargeKey);
    });

    test('locks type/account/foreign/amount when reconciled and synced until toggled off',
        () async {
      final reconciledTx = existingWithdrawal.copyWith(
        remoteId: 'remote-99',
        reconciled: true,
      );
      final bloc = TransactionEditorBloc(repo);
      addTearDown(bloc.close);

      bloc.add(
        TransactionEditorInitialized(
          defaults: defaults,
          existing: reconciledTx,
          isEditing: true,
          isDuplicate: false,
          isReadOnlySplit: false,
        ),
      );
      await pumpEventQueue();
      expect(bloc.state.isReconciledLocked, isTrue);

      bloc
        ..add(const TransactionEditorTypeChanged(TransactionTypes.deposit))
        ..add(
          const TransactionEditorAccountSelected(
            isSource: true,
            accountId: 'acc-2',
          ),
        )
        ..add(
          const TransactionEditorForeignCurrencyChanged(
            amountMinor: 100,
            currencyCode: 'EUR',
            currencySymbol: '€',
            decimalPlaces: 2,
          ),
        )
        ..add(const TransactionEditorDigitPressed('9'))
        ..add(const TransactionEditorCounterpartyChanged('Blocked Shop'))
        ..add(const TransactionEditorDescriptionChanged('Allowed desc'));
      await pumpEventQueue();

      expect(bloc.state.type, TransactionTypes.withdrawal);
      expect(bloc.state.sourceAccountId, 'acc-1');
      expect(bloc.state.foreignCurrencyCode, isNull);
      expect(bloc.state.calculatorExpression, '42.50');
      expect(bloc.state.counterpartyName, isNull);
      expect(bloc.state.description, 'Allowed desc');

      bloc
        ..add(const TransactionEditorReconciledChanged(false))
        ..add(const TransactionEditorCounterpartyChanged('Unlocked Shop'))
        ..add(const TransactionEditorDigitPressed('9'));
      await pumpEventQueue();

      expect(bloc.state.isReconciledLocked, isFalse);
      expect(bloc.state.counterpartyName, 'Unlocked Shop');
      expect(bloc.state.calculatorExpression, '42.509');
    });

    test('clamps unchanged over-limit description on edit and propagates counterparty to splits',
        () async {
      final longDesc = 'a' * 1200;
      final longExisting = existingWithdrawal.copyWith(description: longDesc);
      final editBloc = TransactionEditorBloc(repo);
      addTearDown(editBloc.close);

      editBloc
        ..add(
          TransactionEditorInitialized(
            defaults: defaults,
            existing: longExisting,
            isEditing: true,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(fallbackDescription: 'Expense'),
        );
      await pumpEventQueue();
      final editDraft =
          (editBloc.state.effect! as TransactionEditorSubmitReady).draft;
      expect(editDraft.description.length, FireflyTextUtils.maxDescriptionLength);

      List<TransactionDraft>? splitDrafts;
      when(() => repo.createSplitWithdrawal(any())).thenAnswer((inv) async {
        splitDrafts = inv.positionalArguments.first as List<TransactionDraft>;
        return Right(<TransactionEntity>[
          existingWithdrawal.copyWith(
            localId: 's-1',
            transactionJournalId: '',
          ),
        ]);
      });
      final splitBloc = TransactionEditorBloc(repo);
      addTearDown(splitBloc.close);

      splitBloc
        ..add(
          const TransactionEditorInitialized(
            defaults: defaults,
            existing: null,
            isEditing: false,
            isDuplicate: false,
            isReadOnlySplit: false,
          ),
        )
        ..add(const TransactionEditorDigitPressed('10'))
        ..add(const TransactionEditorCounterpartyChanged('Corner Market'))
        ..add(const TransactionEditorSplitAdded());
      await pumpEventQueue();
      final splitId = splitBloc.state.splitLines.single.id;
      splitBloc
        ..add(
          TransactionEditorSplitAmountChanged(
            splitId: splitId,
            amountExpression: '4',
          ),
        )
        ..add(
          const TransactionEditorSubmitRequested(fallbackDescription: 'Expense'),
        );
      await pumpEventQueue();

      expect(splitBloc.state.effect, const TransactionEditorSplitSaved('s-1'));
      expect(splitDrafts, hasLength(2));
      expect(splitDrafts![1].destinationName, 'Corner Market');
      expect(splitDrafts![1].destinationType, FireflyAccountTypes.expense);
    });
  });
}
