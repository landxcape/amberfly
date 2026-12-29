import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/accounts/domain/entities/account_balance_calculator.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 25);

  Transaction makeTx({
    required String localId,
    required String type,
    required int amountMinor,
    String? sourceId,
    String? destinationId,
    String currencyCode = 'USD',
    int? pcAmountMinor,
    String syncState = SyncStates.pendingCreate,
    String? remoteId,
    bool isDeleted = false,
  }) {
    return Transaction(
      localId: localId,
      remoteId: remoteId,
      type: type,
      date: now,
      amountMinor: amountMinor,
      pcAmountMinor: pcAmountMinor,
      currencyCode: currencyCode,
      currencySymbol: r'$',
      currencyDecimalPlaces: 2,
      sourceId: sourceId,
      destinationId: destinationId,
      description: 'Test',
      reconciled: false,
      isDeleted: isDeleted,
      splitCount: 1,
      syncState: syncState,
      createdAt: now,
      updatedAt: now,
    );
  }

  group('AccountBalanceCalculator.computePendingDeltas', () {
    test('applies deposit, withdrawal, and transfer pending_create deltas', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas([
        makeTx(
          localId: 't1',
          type: TransactionTypes.deposit,
          amountMinor: 5000,
          destinationId: 'a1',
        ),
        makeTx(
          localId: 't2',
          type: TransactionTypes.withdrawal,
          amountMinor: 1200,
          sourceId: 'a1',
        ),
        makeTx(
          localId: 't3',
          type: TransactionTypes.transfer,
          amountMinor: 2000,
          sourceId: 'a1',
          destinationId: 'a2',
        ),
      ]);

      expect(deltas['a1'], 1800);
      expect(deltas['a2'], 2000);
    });

    test('reverses delta for pending_delete transactions', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas([
        makeTx(
          localId: 't1',
          type: TransactionTypes.withdrawal,
          amountMinor: 3000,
          sourceId: 'a1',
          remoteId: 'r1',
          syncState: SyncStates.pendingDelete,
          isDeleted: true,
        ),
        makeTx(
          localId: 't2',
          type: TransactionTypes.deposit,
          amountMinor: 1000,
          destinationId: 'a1',
          remoteId: 'r2',
          syncState: SyncStates.pendingDelete,
          isDeleted: true,
        ),
      ]);

      expect(deltas['a1'], 2000);
    });

    test('ignores synced transactions and non-pending deleted rows', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas([
        makeTx(
          localId: 't1',
          type: TransactionTypes.withdrawal,
          amountMinor: 9999,
          sourceId: 'a1',
          syncState: SyncStates.synced,
        ),
        makeTx(
          localId: 't2',
          type: TransactionTypes.deposit,
          amountMinor: 5000,
          destinationId: 'a1',
          syncState: SyncStates.pendingCreate,
          isDeleted: true,
        ),
      ]);

      expect(deltas, isEmpty);
    });

    test('pending_update applies delta for amount change using previous snapshot', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas(
        [
          makeTx(
            localId: 't1',
            type: TransactionTypes.withdrawal,
            amountMinor: 2500,
            sourceId: 'a1',
            remoteId: 'r1',
            syncState: SyncStates.pendingUpdate,
          ),
        ],
        previousByLocalId: {
          't1': (
            type: TransactionTypes.withdrawal,
            amountMinor: 1000,
            sourceId: 'a1',
            destinationId: null,
          ),
        },
      );

      // Reverses -1000 (+1000), applies -2500 => net -1500
      expect(deltas['a1'], -1500);
    });

    test('pending_update handles account swap accurately', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas(
        [
          makeTx(
            localId: 't1',
            type: TransactionTypes.withdrawal,
            amountMinor: 1800,
            sourceId: 'a2',
            remoteId: 'r1',
            syncState: SyncStates.pendingUpdate,
          ),
        ],
        previousByLocalId: {
          't1': (
            type: TransactionTypes.withdrawal,
            amountMinor: 1500,
            sourceId: 'a1',
            destinationId: null,
          ),
        },
      );

      expect(deltas['a1'], 1500);
      expect(deltas['a2'], -1800);
    });

    test('pending_update handles type flip accurately', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas(
        [
          makeTx(
            localId: 't1',
            type: TransactionTypes.deposit,
            amountMinor: 2000,
            destinationId: 'a1',
            remoteId: 'r1',
            syncState: SyncStates.pendingUpdate,
          ),
        ],
        previousByLocalId: {
          't1': (
            type: TransactionTypes.withdrawal,
            amountMinor: 1000,
            sourceId: 'a1',
            destinationId: null,
          ),
        },
      );

      // Reverses withdrawal (-1000 => +1000), applies deposit (+2000) => +3000
      expect(deltas['a1'], 3000);
    });

    test('failed with remoteId applies delta when previous snapshot is present', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas(
        [
          makeTx(
            localId: 't1',
            type: TransactionTypes.transfer,
            amountMinor: 4000,
            sourceId: 'a1',
            destinationId: 'a2',
            remoteId: 'r1',
            syncState: SyncStates.failed,
          ),
        ],
        previousByLocalId: {
          't1': (
            type: TransactionTypes.transfer,
            amountMinor: 3000,
            sourceId: 'a1',
            destinationId: 'a2',
          ),
        },
      );

      expect(deltas['a1'], -1000);
      expect(deltas['a2'], 1000);
    });

    test('pending_update without previous snapshot falls back to no delta', () {
      final deltas = AccountBalanceCalculator.computePendingDeltas(
        [
          makeTx(
            localId: 't1',
            type: TransactionTypes.withdrawal,
            amountMinor: 2500,
            sourceId: 'a1',
            remoteId: 'r1',
            syncState: SyncStates.pendingUpdate,
          ),
        ],
        previousByLocalId: const <String, PreviousTxSnapshot>{},
      );

      expect(deltas, isEmpty);
    });
  });

  group('AccountBalanceCalculator.computeSummary', () {
    test('computes net worth from active net-worth asset, cash, and liability accounts', () {
      const accounts = <AccountEntity>[
        AccountEntity(
          id: '1',
          name: 'Checking',
          type: FireflyAccountTypes.asset,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: 100000,
          liveBalanceMinor: 105000,
          pendingDeltaMinor: 5000,
        ),
        AccountEntity(
          id: '2',
          name: 'Wallet',
          type: FireflyAccountTypes.cash,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: 15000,
          liveBalanceMinor: 15000,
        ),
        AccountEntity(
          id: '3',
          name: 'Savings Vault',
          type: FireflyAccountTypes.asset,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: 500000,
          liveBalanceMinor: 500000,
        ),
        AccountEntity(
          id: '4',
          name: 'Credit Card',
          type: FireflyAccountTypes.liability,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: -25000,
          liveBalanceMinor: -25000,
        ),
        AccountEntity(
          id: '5',
          name: 'Excluded Account',
          type: FireflyAccountTypes.asset,
          includeNetWorth: false,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: 999999,
          liveBalanceMinor: 999999,
        ),
        AccountEntity(
          id: '6',
          name: 'Inactive Account',
          type: FireflyAccountTypes.asset,
          active: false,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: 888888,
          liveBalanceMinor: 888888,
        ),
        AccountEntity(
          id: '7',
          name: 'Coffee Shop',
          type: FireflyAccountTypes.expense,
          currencyCode: 'USD',
          currencySymbol: r'$',
          currentBalanceMinor: -5000,
          liveBalanceMinor: -5000,
        ),
      ];

      final summary = AccountBalanceCalculator.computeSummary(
        accounts: accounts,
        allTimeExpenseMinor: 4000,
        allTimeIncomeMinor: 12000,
      );

      // Net worth = 105000 + 15000 + 500000 - 25000 = 595000
      expect(summary.netWorthMinor, 595000);
      expect(summary.allTimeExpenseMinor, 4000);
      expect(summary.allTimeIncomeMinor, 12000);
      expect(summary.currencyCode, 'USD');
      expect(summary.currencySymbol, r'$');
    });
  });

  group('AccountBalanceCalculator.computeAllTimeTotals', () {
    test('sums non-deleted deposits and withdrawals matching primary currency or pcAmountMinor', () {
      final totals = AccountBalanceCalculator.computeAllTimeTotals(
        [
          makeTx(
            localId: 'e1',
            type: TransactionTypes.withdrawal,
            amountMinor: 2500,
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'e2',
            type: TransactionTypes.withdrawal,
            amountMinor: 1000,
            currencyCode: 'EUR',
            pcAmountMinor: 1100,
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'e3',
            type: TransactionTypes.withdrawal,
            amountMinor: 5000,
            currencyCode: 'JPY',
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'e4',
            type: TransactionTypes.withdrawal,
            amountMinor: 9999,
            isDeleted: true,
            syncState: SyncStates.pendingDelete,
          ),
          makeTx(
            localId: 'i1',
            type: TransactionTypes.deposit,
            amountMinor: 8000,
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 't1',
            type: TransactionTypes.transfer,
            amountMinor: 3000,
            sourceId: 'a1',
            destinationId: 'a2',
            syncState: SyncStates.synced,
          ),
        ],
        primaryCurrencyCode: 'USD',
      );

      expect(totals.expenseMinor, 3600);
      expect(totals.incomeMinor, 8000);
    });

    test('excludes withdrawals and deposits touching include_net_worth: false accounts', () {
      final totals = AccountBalanceCalculator.computeAllTimeTotals(
        [
          makeTx(
            localId: 'e-nw',
            type: TransactionTypes.withdrawal,
            amountMinor: 1000000,
            currencyCode: 'NPR',
            sourceId: 'checking',
            destinationId: 'food',
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'e-off-nw',
            type: TransactionTypes.withdrawal,
            amountMinor: 300000,
            currencyCode: 'NPR',
            sourceId: 'escrow-nominee',
            destinationId: 'auto-loan',
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'i-nw',
            type: TransactionTypes.deposit,
            amountMinor: 2000000,
            currencyCode: 'NPR',
            sourceId: 'salary',
            destinationId: 'checking',
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'i-off-nw',
            type: TransactionTypes.deposit,
            amountMinor: 200000,
            currencyCode: 'NPR',
            sourceId: 'auto-loan',
            destinationId: 'escrow-nominee',
            syncState: SyncStates.synced,
          ),
          makeTx(
            localId: 'trf-funding',
            type: TransactionTypes.transfer,
            amountMinor: 100000,
            currencyCode: 'NPR',
            sourceId: 'wallet',
            destinationId: 'escrow-nominee',
            syncState: SyncStates.synced,
          ),
        ],
        primaryCurrencyCode: 'NPR',
        excludedAccountIds: const <String>{'escrow-nominee', 'auto-loan'},
      );

      expect(totals.expenseMinor, 1000000);
      expect(totals.incomeMinor, 2000000);
    });

    test('excludedBalanceAccountIds skips expense/revenue but includes off-NW asset/liability', () {
      Account acct(String id, String type, bool includeNw) => Account(
            id: id,
            name: id,
            type: type,
            active: true,
            includeNetWorth: includeNw,
            objectHasCurrencySetting: true,
            currencyCode: 'NPR',
            currencyName: 'Nepalese Rupee',
            currencySymbol: 'Rs.',
            currencyDecimalPlaces: 2,
            currentBalanceMinor: 0,
            openingBalanceMinor: 0,
            virtualBalanceMinor: 0,
          );

      final excluded = AccountBalanceCalculator.excludedBalanceAccountIds([
        acct('checking', FireflyAccountTypes.asset, true),
        acct('escrow-nominee', FireflyAccountTypes.asset, false),
        acct('auto-loan', FireflyAccountTypes.liability, false),
        acct('food-exp', FireflyAccountTypes.expense, false),
        acct('salary-rev', FireflyAccountTypes.revenue, false),
      ]);

      expect(excluded, <String>{'escrow-nominee', 'auto-loan'});
    });
  });
}
