import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/usecases/get_accounts_usecase.dart';
import 'package:amberfly/features/accounts/domain/usecases/refresh_accounts_usecase.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_bloc.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_event.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_state.dart';
import 'package:amberfly/features/accounts/presentation/screens/accounts_screen.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetAccountsUseCase extends Mock implements GetAccountsUseCase {}

class _MockRefreshAccountsUseCase extends Mock implements RefreshAccountsUseCase {}

void main() {
  late _MockGetAccountsUseCase getAccounts;
  late _MockRefreshAccountsUseCase refreshAccounts;

  const sampleAccount = AccountEntity(
    id: '1',
    name: 'Main Checking',
    type: FireflyAccountTypes.asset,
    currencyCode: 'USD',
    currencySymbol: r'$',
    currentBalanceMinor: 100000,
    liveBalanceMinor: 100000,
  );

  const sampleSummary = AccountsSummaryEntity(
    netWorthMinor: 100000,
    currencyCode: 'USD',
    currencySymbol: r'$',
    accounts: [sampleAccount],
  );

  const updatedSummary = AccountsSummaryEntity(
    netWorthMinor: 120000,
    currencyCode: 'USD',
    currencySymbol: r'$',
    accounts: [
      AccountEntity(
        id: '1',
        name: 'Main Checking',
        type: FireflyAccountTypes.asset,
        currencyCode: 'USD',
        currencySymbol: r'$',
        currentBalanceMinor: 120000,
        liveBalanceMinor: 120000,
      ),
    ],
  );

  setUp(() {
    getAccounts = _MockGetAccountsUseCase();
    refreshAccounts = _MockRefreshAccountsUseCase();
  });

  AccountsBloc buildBloc() => AccountsBloc(getAccounts, refreshAccounts);

  group('AccountsBloc', () {
    blocTest<AccountsBloc, AccountsState>(
      'emits [loading, loaded] on started success',
      build: () {
        when(() => getAccounts()).thenAnswer((_) async => const Right(sampleSummary));
        return buildBloc();
      },
      act: (bloc) => bloc.add(const AccountsEvent.started()),
      expect: () => [
        const AccountsState.loading(),
        const AccountsState.loaded(summary: sampleSummary),
      ],
    );

    blocTest<AccountsBloc, AccountsState>(
      'emits [loading, error] on started failure',
      build: () {
        when(() => getAccounts()).thenAnswer(
          (_) async => const Left(AppError.storage('DB error')),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(const AccountsEvent.started()),
      expect: () => [
        const AccountsState.loading(),
        const AccountsState.error(AppError.storage('DB error')),
      ],
    );

    blocTest<AccountsBloc, AccountsState>(
      'keeps cached data and sets isOffline when refresh fails with NetworkError',
      build: () {
        when(() => refreshAccounts()).thenAnswer(
          (_) async => const Left(AppError.network('Offline')),
        );
        return buildBloc();
      },
      seed: () => const AccountsState.loaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const AccountsEvent.refreshed()),
      expect: () => [
        const AccountsState.loaded(summary: sampleSummary, isRefreshing: true),
        const AccountsState.loaded(summary: sampleSummary, isRefreshing: false, isOffline: true),
      ],
    );

    blocTest<AccountsBloc, AccountsState>(
      'updates filter when filterChanged is added',
      build: buildBloc,
      seed: () => const AccountsState.loaded(summary: sampleSummary),
      act: (bloc) => bloc.add(const AccountsEvent.filterChanged(AccountFilter.assets)),
      expect: () => [
        const AccountsState.loaded(summary: sampleSummary, filter: AccountFilter.assets),
      ],
    );

    blocTest<AccountsBloc, AccountsState>(
      'reloads from local storage without calling remote refresh on localReloaded',
      build: () {
        when(() => getAccounts()).thenAnswer((_) async => const Right(updatedSummary));
        return buildBloc();
      },
      seed: () => const AccountsState.loaded(
        summary: sampleSummary,
        filter: AccountFilter.assets,
      ),
      act: (bloc) => bloc.add(const AccountsEvent.localReloaded()),
      expect: () => [
        const AccountsState.loaded(
          summary: updatedSummary,
          filter: AccountFilter.assets,
        ),
      ],
      verify: (_) {
        verify(() => getAccounts()).called(1);
        verifyNever(() => refreshAccounts());
      },
    );
  });

  group('AccountsScreen.groupByType', () {
    test('groups accounts strictly by Firefly native account types', () {
      const cash = AccountEntity(
        id: '1',
        name: 'Cash',
        type: FireflyAccountTypes.cash,
        currencyCode: 'NPR',
        currencySymbol: 'Rs',
        currentBalanceMinor: 10000,
        liveBalanceMinor: 10000,
      );
      const bank = AccountEntity(
        id: '2',
        name: 'Primary Checking',
        type: FireflyAccountTypes.asset,
        currencyCode: 'NPR',
        currencySymbol: 'Rs',
        currentBalanceMinor: 20000,
        liveBalanceMinor: 20000,
      );
      const liability = AccountEntity(
        id: '3',
        name: 'PRIMARY CREDIT CARD',
        type: FireflyAccountTypes.liabilities,
        currencyCode: 'NPR',
        currencySymbol: 'Rs',
        currentBalanceMinor: -15000,
        liveBalanceMinor: -15000,
      );
      const expense = AccountEntity(
        id: '4',
        name: 'Groceries',
        type: FireflyAccountTypes.expense,
        currencyCode: 'NPR',
        currencySymbol: 'Rs',
        currentBalanceMinor: 5000,
        liveBalanceMinor: 5000,
      );
      const revenue = AccountEntity(
        id: '5',
        name: 'Salary',
        type: FireflyAccountTypes.revenue,
        currencyCode: 'NPR',
        currencySymbol: 'Rs',
        currentBalanceMinor: -50000,
        liveBalanceMinor: -50000,
      );
      const system = AccountEntity(
        id: '6',
        name: 'Initial Balance',
        type: 'initial-balance',
        currencyCode: 'NPR',
        currencySymbol: 'Rs',
        currentBalanceMinor: -100000,
        liveBalanceMinor: -100000,
      );

      final grouped = AccountsScreen.groupByType(const [
        system,
        revenue,
        expense,
        liability,
        bank,
        cash,
      ]);

      expect(
        grouped.map((g) => g.$1).toList(),
        [
          AccountsScreen.assetsGroupKey,
          AccountsScreen.liabilitiesGroupKey,
          AccountsScreen.expensesGroupKey,
          AccountsScreen.revenueGroupKey,
          AccountsScreen.systemGroupKey,
        ],
      );
      expect(grouped[0].$2.map((a) => a.id), ['2', '1']);
      expect(grouped[1].$2.map((a) => a.id), ['3']);
      expect(grouped[2].$2.map((a) => a.id), ['4']);
      expect(grouped[3].$2.map((a) => a.id), ['5']);
      expect(grouped[4].$2.map((a) => a.id), ['6']);
    });
  });
}
