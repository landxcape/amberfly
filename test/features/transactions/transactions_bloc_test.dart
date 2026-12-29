import 'dart:async';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/usecases/create_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_editor_defaults_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_ledger_summary_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transaction_by_id_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/update_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockGetTransactionsUseCase extends Mock
    implements GetTransactionsUseCase {}

class MockGetTransactionByIdUseCase extends Mock
    implements GetTransactionByIdUseCase {}

class MockCreateTransactionUseCase extends Mock
    implements CreateTransactionUseCase {}

class MockUpdateTransactionUseCase extends Mock
    implements UpdateTransactionUseCase {}

class MockDeleteTransactionUseCase extends Mock
    implements DeleteTransactionUseCase {}

class MockGetEditorDefaultsUseCase extends Mock
    implements GetEditorDefaultsUseCase {}

class MockGetLedgerSummaryUseCase extends Mock
    implements GetLedgerSummaryUseCase {}

void main() {
  late MockGetTransactionsUseCase getTransactions;
  late MockGetTransactionByIdUseCase getTransactionById;
  late MockCreateTransactionUseCase createTransaction;
  late MockUpdateTransactionUseCase updateTransaction;
  late MockDeleteTransactionUseCase deleteTransaction;
  late MockGetEditorDefaultsUseCase getEditorDefaults;
  late MockGetLedgerSummaryUseCase getLedgerSummary;

  final now = DateTime(2026, 12, 25, 10);

  final sampleTx = TransactionEntity(
    localId: 'local-1',
    externalId: 'ext-1',
    remoteId: 'remote-1',
    transactionJournalId: 'journal-1',
    type: TransactionTypes.withdrawal,
    date: now,
    amountMinor: 1250,
    currencyCode: 'USD',
    currencySymbol: r'$',
    description: 'Coffee',
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );

  final sampleSummary = LedgerSummary(
    totalNetWorthMinor: 60000,
    monthIncomeMinor: 100000,
    monthExpenseMinor: 25000,
    currencyCode: 'USD',
    currencySymbol: r'$',
    lastSyncedAt: now,
  );

  final sampleDraft = TransactionDraft(
    type: TransactionTypes.transfer,
    date: now,
    amountMinor: 1250,
    currencyCode: 'USD',
    currencySymbol: r'$',
    description: 'Coffee moved',
  );

  setUpAll(() {
    registerFallbackValue(const TransactionFilter());
    registerFallbackValue(sampleDraft);
  });

  setUp(() {
    getTransactions = MockGetTransactionsUseCase();
    getTransactionById = MockGetTransactionByIdUseCase();
    createTransaction = MockCreateTransactionUseCase();
    updateTransaction = MockUpdateTransactionUseCase();
    deleteTransaction = MockDeleteTransactionUseCase();
    getEditorDefaults = MockGetEditorDefaultsUseCase();
    getLedgerSummary = MockGetLedgerSummaryUseCase();
  });

  TransactionsBloc buildBloc() => TransactionsBloc(
        getTransactions,
        getTransactionById,
        createTransaction,
        updateTransaction,
        deleteTransaction,
        getEditorDefaults,
        getLedgerSummary,
      );

  group('TransactionsBloc', () {
    blocTest<TransactionsBloc, TransactionsState>(
      'emits [loading, loaded] on loadLedger success',
      build: () {
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => Right([sampleTx]));
        when(() => getLedgerSummary())
            .thenAnswer((_) async => Right(sampleSummary));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const TransactionsEvent.loadLedger()),
      expect: () => [
        const TransactionsState.loading(),
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
        ),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'emits [loading, failure] on loadLedger error',
      build: () {
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => const Left(AppError.storage('db error')));
        when(() => getLedgerSummary())
            .thenAnswer((_) async => Right(sampleSummary));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const TransactionsEvent.loadLedger()),
      expect: () => [
        const TransactionsState.loading(),
        const TransactionsState.failure(AppError.storage('db error')),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'toggles hideBalances in loaded state',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const TransactionsEvent.toggleHideBalances()),
      expect: () => [
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          hideBalances: true,
        ),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'filters by type and clears filters',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
      ),
      build: () {
        when(() => getTransactions(filter: any(named: 'filter')))
            .thenAnswer((_) async => const Right([]));
        return buildBloc();
      },
      act: (bloc) async {
        bloc.add(
          const TransactionsEvent.typeFilterChanged(TransactionTypes.deposit),
        );
        await Future<void>.delayed(Duration.zero);
        bloc.add(const TransactionsEvent.clearFilters());
      },
      expect: () => [
        TransactionsState.loaded(
          transactions: const [],
          summary: sampleSummary,
          filter: const TransactionFilter(type: TransactionTypes.deposit),
        ),
        TransactionsState.loaded(
          transactions: const [],
          summary: sampleSummary,
          filter: const TransactionFilter(),
        ),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'creates transaction and emits TransactionsSaved effect',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
      ),
      build: () {
        when(() => createTransaction(any()))
            .thenAnswer((_) async => Right(sampleTx));
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        TransactionsEvent.saveTransaction(draft: sampleDraft),
      ),
      expect: () => [
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          isSubmitting: true,
        ),
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          isSubmitting: false,
          editingTransaction: sampleTx,
          effect: const TransactionsSaved(),
        ),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'updates transaction preserving externalId and emits TransactionsSaved',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
        editingTransaction: sampleTx,
      ),
      build: () {
        final updated = sampleTx.copyWith(
          type: TransactionTypes.transfer,
          description: 'Coffee moved',
          syncState: SyncStates.pendingUpdate,
        );
        when(
          () => updateTransaction(
            localId: any(named: 'localId'),
            draft: any(named: 'draft'),
          ),
        ).thenAnswer((_) async => Right(updated));
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        TransactionsEvent.saveTransaction(
          transactionId: sampleTx.localId,
          draft: sampleDraft,
        ),
      ),
      expect: () => [
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          editingTransaction: sampleTx,
          isSubmitting: true,
        ),
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          editingTransaction: sampleTx.copyWith(
            type: TransactionTypes.transfer,
            description: 'Coffee moved',
            syncState: SyncStates.pendingUpdate,
          ),
          isSubmitting: false,
          effect: const TransactionsSaved(),
        ),
      ],
      verify: (_) {
        verify(
          () => updateTransaction(
            localId: sampleTx.localId,
            draft: sampleDraft,
          ),
        ).called(1);
      },
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'deletes transaction and removes it from list',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
      ),
      build: () {
        when(() => deleteTransaction(sampleTx.localId))
            .thenAnswer((_) async => const Right(unit));
        return buildBloc();
      },
      act: (bloc) =>
          bloc.add(TransactionsEvent.deleteTransaction(sampleTx.localId)),
      expect: () => [
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          isSubmitting: true,
        ),
        TransactionsState.loaded(
          transactions: const [],
          summary: sampleSummary,
          isSubmitting: false,
          effect: TransactionsDeleted(sampleTx.localId),
        ),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'surfaces TransactionsActionFailed when saveTransaction fails',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
      ),
      build: () {
        when(() => createTransaction(any())).thenAnswer(
          (_) async => const Left(AppError.storage('write failed')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        TransactionsEvent.saveTransaction(draft: sampleDraft),
      ),
      expect: () => [
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          isSubmitting: true,
        ),
        TransactionsState.loaded(
          transactions: [sampleTx],
          summary: sampleSummary,
          isSubmitting: false,
          effect: const TransactionsActionFailed(
            AppError.storage('write failed'),
          ),
        ),
      ],
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'ignores saveTransaction while already submitting (double-submit guard)',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
        isSubmitting: true,
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(
        TransactionsEvent.saveTransaction(draft: sampleDraft),
      ),
      expect: () => <TransactionsState>[],
      verify: (_) {
        verifyNever(() => createTransaction(any()));
        verifyNever(
          () => updateTransaction(
            localId: any(named: 'localId'),
            draft: any(named: 'draft'),
          ),
        );
      },
    );

    blocTest<TransactionsBloc, TransactionsState>(
      'ignores stale filter result when a newer filter completes first',
      seed: () => TransactionsState.loaded(
        transactions: [sampleTx],
        summary: sampleSummary,
      ),
      build: () {
        final slow = Completer<Either<AppError, List<TransactionEntity>>>();
        final fast = Completer<Either<AppError, List<TransactionEntity>>>();
        when(
          () => getTransactions(
            filter: const TransactionFilter(type: TransactionTypes.withdrawal),
          ),
        ).thenAnswer((_) => slow.future);
        when(
          () => getTransactions(
            filter: const TransactionFilter(type: TransactionTypes.deposit),
          ),
        ).thenAnswer((_) => fast.future);
        Future<void>.delayed(Duration.zero, () {
          fast.complete(const Right([]));
          slow.complete(Right([sampleTx]));
        });
        return buildBloc();
      },
      act: (bloc) async {
        bloc.add(
          const TransactionsEvent.typeFilterChanged(
            TransactionTypes.withdrawal,
          ),
        );
        bloc.add(
          const TransactionsEvent.typeFilterChanged(
            TransactionTypes.deposit,
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
      },
      expect: () => [
        TransactionsState.loaded(
          transactions: const [],
          summary: sampleSummary,
          filter: const TransactionFilter(type: TransactionTypes.deposit),
        ),
      ],
    );
  });
}
