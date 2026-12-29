import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_ledger_summary_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_prior_net_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetTransactions extends Mock implements GetTransactionsUseCase {}

class _MockGetLedgerSummary extends Mock implements GetLedgerSummaryUseCase {}

class _MockGetPriorNet extends Mock implements GetPriorNetUseCase {}

class _MockDeleteTransaction extends Mock implements DeleteTransactionUseCase {}

class _MockRestoreTransaction extends Mock
    implements RestoreTransactionUseCase {}

class _MockTransactionsRepository extends Mock
    implements TransactionsRepository {}

void main() {
  late _MockGetTransactions getTransactions;
  late _MockGetLedgerSummary getLedgerSummary;
  late _MockGetPriorNet getPriorNet;
  late _MockDeleteTransaction deleteTransaction;
  late _MockRestoreTransaction restoreTransaction;
  late _MockTransactionsRepository repo;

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
    description: 'Market',
    syncState: SyncStates.synced,
    createdAt: now,
    updatedAt: now,
  );

  const sampleSummary = LedgerSummary(
    totalNetWorthMinor: 50000,
    currencyCode: 'USD',
    currencySymbol: r'$',
  );

  setUpAll(() {
    registerFallbackValue(const TransactionFilter());
    registerFallbackValue(PeriodMode.monthly);
  });

  setUp(() {
    getTransactions = _MockGetTransactions();
    getLedgerSummary = _MockGetLedgerSummary();
    getPriorNet = _MockGetPriorNet();
    deleteTransaction = _MockDeleteTransaction();
    restoreTransaction = _MockRestoreTransaction();
    repo = _MockTransactionsRepository();

    when(() => getTransactions(filter: any(named: 'filter')))
        .thenAnswer((_) async => Right(<TransactionEntity>[sampleTx]));
    when(() => getLedgerSummary())
        .thenAnswer((_) async => const Right(sampleSummary));
    when(() => getPriorNet(any()))
        .thenAnswer((_) async => const Right(1000));
    when(() => repo.getRecordsDisplayPrefs()).thenAnswer(
      (_) async => const Right(
        (mode: PeriodMode.monthly, showTotal: true, carryOver: true),
      ),
    );
    when(
      () => repo.setRecordsDisplayPrefs(
        mode: any(named: 'mode'),
        showTotal: any(named: 'showTotal'),
        carryOver: any(named: 'carryOver'),
      ),
    ).thenAnswer((_) async => const Right(unit));
  });

  RecordsBloc buildBloc() => RecordsBloc(
        getTransactions,
        getLedgerSummary,
        getPriorNet,
        deleteTransaction,
        restoreTransaction,
        transactionsRepository: repo,
      );

  group('RecordsBloc', () {
    blocTest<RecordsBloc, RecordsState>(
      'loads prefs, period transactions, and carry-over on RecordsStarted',
      build: buildBloc,
      act: (bloc) => bloc.add(const RecordsStarted()),
      verify: (bloc) {
        final state = bloc.state;
        expect(state, isA<RecordsLoaded>());
        final loaded = state as RecordsLoaded;
        expect(loaded.carryOver, isTrue);
        expect(loaded.carryOverMinor, 1000);
        expect(loaded.periodExpenseMinor, 2500);
        expect(loaded.transactions, <TransactionEntity>[sampleTx]);
      },
    );

    blocTest<RecordsBloc, RecordsState>(
      'blocks shifting into the future from current period',
      build: buildBloc,
      act: (bloc) async {
        bloc.add(const RecordsStarted());
        await Future<void>.delayed(Duration.zero);
        clearInteractions(getTransactions);
        bloc.add(const RecordsPeriodShifted(1));
      },
      verify: (_) {
        verifyNever(() => getTransactions(filter: any(named: 'filter')));
      },
    );

    blocTest<RecordsBloc, RecordsState>(
      'emits RecordsDeleted then clears effect cleanly',
      build: () {
        when(() => deleteTransaction('tx-1'))
            .thenAnswer((_) async => const Right(unit));
        return buildBloc();
      },
      act: (bloc) async {
        bloc.add(const RecordsStarted());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const RecordsDeleteRequested('tx-1'));
      },
      verify: (bloc) {
        final loaded = bloc.state as RecordsLoaded;
        expect(loaded.effect, const RecordsDeleted('tx-1'));
      },
    );

    blocTest<RecordsBloc, RecordsState>(
      'surfaces RecordsFailure on initial load error',
      build: () {
        when(() => getTransactions(filter: any(named: 'filter'))).thenAnswer(
          (_) async => const Left(AppError.storage('db fail')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const RecordsStarted()),
      expect: () => <RecordsState>[
        const RecordsLoading(),
        const RecordsFailure(AppError.storage('db fail')),
      ],
    );
  });
}
