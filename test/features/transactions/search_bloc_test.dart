import 'dart:async';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetTransactions extends Mock implements GetTransactionsUseCase {}

class _MockDeleteTransaction extends Mock implements DeleteTransactionUseCase {}

class _MockRestoreTransaction extends Mock
    implements RestoreTransactionUseCase {}

class _MockTransactionsRepository extends Mock
    implements TransactionsRepository {}

void main() {
  late _MockGetTransactions getTransactions;
  late _MockDeleteTransaction deleteTransaction;
  late _MockRestoreTransaction restoreTransaction;
  late _MockTransactionsRepository transactionsRepository;

  final now = DateTime(2026, 12, 25, 10);
  final sampleTx = TransactionEntity(
    localId: 'tx-1',
    externalId: 'ext-1',
    type: TransactionTypes.withdrawal,
    date: now,
    amountMinor: 1500,
    currencyCode: 'USD',
    currencySymbol: r'$',
    description: 'Coffee',
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );

  setUpAll(() {
    registerFallbackValue(const TransactionFilter());
  });

  setUp(() {
    getTransactions = _MockGetTransactions();
    deleteTransaction = _MockDeleteTransaction();
    restoreTransaction = _MockRestoreTransaction();
    transactionsRepository = _MockTransactionsRepository();
    when(() => transactionsRepository.getBudgets())
        .thenAnswer((_) async => const Right(<EditorBudgetOption>[]));
    when(() => transactionsRepository.getTags())
        .thenAnswer((_) async => const Right(<String>[]));
  });

  SearchBloc buildBloc({bool withRepo = false}) => SearchBloc(
        getTransactions,
        deleteTransaction,
        restoreTransaction,
        transactionsRepository: withRepo ? transactionsRepository : null,
        debounceDuration: const Duration(milliseconds: 5),
      );

  group('SearchBloc', () {
    blocTest<SearchBloc, SearchState>(
      'debounces query changes and emits matching results',
      build: () {
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => Right(<TransactionEntity>[sampleTx]));
        return buildBloc();
      },
      act: (bloc) async {
        bloc.add(const SearchQueryChanged('cof'));
        bloc.add(const SearchQueryChanged('coffee'));
        await Future<void>.delayed(const Duration(milliseconds: 25));
      },
      verify: (bloc) {
        expect(bloc.state.query, 'coffee');
        expect(bloc.state.results, <TransactionEntity>[sampleTx]);
        verify(() => getTransactions(filter: any(named: 'filter'))).called(1);
      },
    );

    blocTest<SearchBloc, SearchState>(
      'ignores stale search response after SearchAllCleared',
      build: () {
        final completer =
            Completer<Either<AppError, List<TransactionEntity>>>();
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) => completer.future);
        Future<void>.delayed(
          const Duration(milliseconds: 10),
          () => completer.complete(Right(<TransactionEntity>[sampleTx])),
        );
        return buildBloc();
      },
      act: (bloc) async {
        bloc.add(const SearchStarted(initialCategoryId: 'cat-1'));
        bloc.add(const SearchAllCleared());
        await Future<void>.delayed(const Duration(milliseconds: 25));
      },
      verify: (bloc) {
        expect(bloc.state, const SearchState());
      },
    );

    blocTest<SearchBloc, SearchState>(
      'emits SearchDeleted effect after deleting a result',
      build: () {
        when(() => deleteTransaction('tx-1'))
            .thenAnswer((_) async => const Right(unit));
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => const Right(<TransactionEntity>[]));
        return buildBloc();
      },
      seed: () => SearchState(
        query: 'coffee',
        results: <TransactionEntity>[sampleTx],
      ),
      act: (bloc) => bloc.add(const SearchDeleteRequested('tx-1')),
      verify: (bloc) {
        expect(bloc.state.effect, const SearchDeleted('tx-1'));
        expect(bloc.state.results, isEmpty);
      },
    );

    blocTest<SearchBloc, SearchState>(
      'SearchStarted forwards initialBudgetId and loads budgets',
      build: () {
        const budgets = <EditorBudgetOption>[
          EditorBudgetOption(id: 'b-1', name: 'Groceries'),
        ];
        when(() => transactionsRepository.getBudgets())
            .thenAnswer((_) async => const Right(budgets));
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => Right(<TransactionEntity>[sampleTx]));
        return buildBloc(withRepo: true);
      },
      act: (bloc) => bloc.add(const SearchStarted(initialBudgetId: 'b-1')),
      verify: (bloc) {
        expect(bloc.state.budgetFilter, 'b-1');
        expect(bloc.state.unbudgetedOnly, isFalse);
        expect(bloc.state.budgets, hasLength(1));
        final captured = verify(
          () => getTransactions(filter: captureAny(named: 'filter')),
        ).captured.single as TransactionFilter;
        expect(captured.budgetId, 'b-1');
        expect(captured.unbudgetedOnly, isFalse);
      },
    );

    blocTest<SearchBloc, SearchState>(
      'initialUnbudgetedOnly overrides initialBudgetId',
      build: () {
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => const Right(<TransactionEntity>[]));
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        const SearchStarted(
          initialBudgetId: 'b-1',
          initialUnbudgetedOnly: true,
        ),
      ),
      verify: (bloc) {
        expect(bloc.state.budgetFilter, isNull);
        expect(bloc.state.unbudgetedOnly, isTrue);
        final captured = verify(
          () => getTransactions(filter: captureAny(named: 'filter')),
        ).captured.single as TransactionFilter;
        expect(captured.budgetId, isNull);
        expect(captured.unbudgetedOnly, isTrue);
      },
    );

    blocTest<SearchBloc, SearchState>(
      'budgetFilter and unbudgetedOnly are mutually exclusive',
      build: () {
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => const Right(<TransactionEntity>[]));
        return buildBloc();
      },
      seed: () => const SearchState(
        budgetFilter: 'b-1',
        budgets: <EditorBudgetOption>[
          EditorBudgetOption(id: 'b-1', name: 'Groceries'),
        ],
      ),
      act: (bloc) async {
        bloc.add(const SearchUnbudgetedToggled(true));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const SearchBudgetFilterChanged('b-1'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const SearchBudgetFilterChanged(null));
      },
      verify: (bloc) {
        expect(bloc.state.budgetFilter, isNull);
        expect(bloc.state.unbudgetedOnly, isFalse);
        expect(bloc.state.budgets, hasLength(1));
        final filters = verify(
          () => getTransactions(filter: captureAny(named: 'filter')),
        ).captured.cast<TransactionFilter>();
        expect(filters, hasLength(2));
        expect(filters[0].budgetId, isNull);
        expect(filters[0].unbudgetedOnly, isTrue);
        expect(filters[1].budgetId, 'b-1');
        expect(filters[1].unbudgetedOnly, isFalse);
        expect(bloc.state.results, isEmpty);
      },
    );

    blocTest<SearchBloc, SearchState>(
      'SearchStarted loads availableTags and defaults to empty on failure',
      build: () {
        when(() => transactionsRepository.getTags())
            .thenAnswer((_) async => const Right(<String>['travel', 'food']));
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => const Right(<TransactionEntity>[]));
        return buildBloc(withRepo: true);
      },
      act: (bloc) => bloc.add(const SearchStarted(initialTag: 'travel')),
      verify: (bloc) {
        expect(bloc.state.availableTags, const <String>['travel', 'food']);
        expect(bloc.state.tagFilter, 'travel');
      },
    );

    blocTest<SearchBloc, SearchState>(
      'SearchStarted defaults availableTags to empty list when getTags fails',
      build: () {
        when(() => transactionsRepository.getTags()).thenAnswer(
          (_) async => const Left(AppError.storage('boom')),
        );
        return buildBloc(withRepo: true);
      },
      act: (bloc) => bloc.add(const SearchStarted()),
      verify: (bloc) {
        expect(bloc.state.availableTags, isEmpty);
      },
    );

    blocTest<SearchBloc, SearchState>(
      'SearchAllCleared clears budget filters but preserves loaded budgets and tags',
      build: buildBloc,
      seed: () => const SearchState(
        budgetFilter: 'b-1',
        tagFilter: 'travel',
        unbudgetedOnly: false,
        budgets: <EditorBudgetOption>[
          EditorBudgetOption(id: 'b-1', name: 'Groceries'),
        ],
        availableTags: <String>['travel', 'food'],
      ),
      act: (bloc) => bloc.add(const SearchAllCleared()),
      verify: (bloc) {
        expect(bloc.state.budgetFilter, isNull);
        expect(bloc.state.tagFilter, isNull);
        expect(bloc.state.unbudgetedOnly, isFalse);
        expect(bloc.state.hasQueryOrFilter, isFalse);
        expect(bloc.state.budgets, hasLength(1));
        expect(bloc.state.availableTags, const <String>['travel', 'food']);
      },
    );
  });
}
