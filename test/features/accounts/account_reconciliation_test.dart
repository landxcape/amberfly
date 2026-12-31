import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/accounts/domain/entities/account_balance_calculator.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/sync/data/models/sync_mappers.dart';
import 'package:amberfly/features/transactions/data/data_sources/local_data_sources/transaction_local_mappers.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:flutter_test/flutter_test.dart';

AccountEntity _account({
  required String id,
  required String name,
  String type = FireflyAccountTypes.asset,
  int liveBalanceMinor = 10000,
  String currencyCode = 'USD',
  String currencySymbol = r'$',
}) {
  return AccountEntity(
    id: id,
    name: name,
    type: type,
    currencyCode: currencyCode,
    currencySymbol: currencySymbol,
    currentBalanceMinor: liveBalanceMinor,
    liveBalanceMinor: liveBalanceMinor,
  );
}

Transaction _txFromDraft(String localId, TransactionDraft draft) {
  final now = DateTime.utc(2026, 12, 27);
  return Transaction(
    localId: localId,
    externalId: localId,
    type: draft.type,
    date: draft.date,
    amountMinor: draft.amountMinor,
    currencyCode: draft.currencyCode,
    currencySymbol: draft.currencySymbol,
    currencyDecimalPlaces: draft.currencyDecimalPlaces,
    sourceId: draft.sourceId,
    sourceName: draft.sourceName,
    sourceType: draft.sourceType,
    destinationId: draft.destinationId,
    destinationName: draft.destinationName,
    destinationType: draft.destinationType,
    categoryId: draft.categoryId,
    categoryName: draft.categoryName,
    description: draft.description,
    notes: draft.notes,
    reconciled: draft.reconciled,
    isDeleted: false,
    splitCount: 1,
    syncState: SyncStates.pendingCreate,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  group('AccountBalanceCalculator.buildReconciliationDraft', () {
    test('positive delta credits asset account from reconciliation counterparty with null sourceId', () {
      final account = _account(
        id: 'acc-asset',
        name: 'Cash Wallet',
        type: FireflyAccountTypes.asset,
        currencyCode: 'NPR',
        currencySymbol: 'Rs.',
        liveBalanceMinor: 50000,
      );

      final draft = AccountBalanceCalculator.buildReconciliationDraft(
        account: account,
        targetBalanceMinor: 62500,
        date: DateTime.utc(2026, 12, 27),
      );

      expect(draft, isNotNull);
      expect(draft!.type, TransactionTypes.reconciliation);
      expect(draft.amountMinor, 12500);
      expect(draft.sourceId, isNull);
      expect(draft.sourceName, 'Cash Wallet reconciliation (NPR)');
      expect(draft.destinationId, 'acc-asset');
      expect(draft.destinationName, 'Cash Wallet');
      expect(draft.description, 'Balance Adjustment Income');
      expect(draft.categoryId, isNull);
      expect(draft.categoryName, isNull);
      expect(draft.reconciled, isTrue);
    });

    test('negative delta debits account to reconciliation counterparty with null destinationId', () {
      final account = _account(
        id: 'acc-bank',
        name: 'Checking',
        liveBalanceMinor: 50000,
      );

      final draft = AccountBalanceCalculator.buildReconciliationDraft(
        account: account,
        targetBalanceMinor: 42000,
        note: '  ATM fee\ncorrection ',
        date: DateTime.utc(2026, 12, 27),
      );

      expect(draft, isNotNull);
      expect(draft!.type, TransactionTypes.reconciliation);
      expect(draft.amountMinor, 8000);
      expect(draft.sourceId, 'acc-bank');
      expect(draft.sourceName, 'Checking');
      expect(draft.destinationId, isNull);
      expect(draft.destinationName, 'Checking reconciliation (USD)');
      expect(draft.description, 'ATM fee correction');
      expect(draft.notes, 'ATM fee\ncorrection');
      expect(draft.categoryId, isNull);
      expect(draft.categoryName, isNull);
    });

    test('negative delta without note uses default Balance Adjustment description', () {
      final draft = AccountBalanceCalculator.buildReconciliationDraft(
        account: _account(id: 'acc-1', name: 'Wallet', liveBalanceMinor: 1000),
        targetBalanceMinor: 750,
      );
      expect(draft?.description, 'Balance Adjustment');
      expect(draft?.notes, isNull);
    });

    test('returns null on zero delta, out-of-limit delta, or non-asset accounts', () {
      final asset = _account(id: 'acc-1', name: 'Checking', liveBalanceMinor: 1000);
      expect(
        AccountBalanceCalculator.buildReconciliationDraft(
          account: asset,
          targetBalanceMinor: 1000,
        ),
        isNull,
      );
      expect(
        AccountBalanceCalculator.buildReconciliationDraft(
          account: asset,
          targetBalanceMinor: 1000 + 1001909202000,
        ),
        isNull,
      );

      for (final type in const <String>[
        FireflyAccountTypes.cash,
        FireflyAccountTypes.expense,
        FireflyAccountTypes.revenue,
        FireflyAccountTypes.liability,
        FireflyAccountTypes.liabilities,
      ]) {
        expect(
          AccountBalanceCalculator.buildReconciliationDraft(
            account: _account(id: 'x', name: 'Other', type: type),
            targetBalanceMinor: 20000,
          ),
          isNull,
        );
      }
    });
  });

  group('Reconciliation payloads & delta math', () {
    test('payload builders set apply_rules: false, fire_webhooks: false, and omit category and reconciliation counterparty names', () {
      final draft = AccountBalanceCalculator.buildReconciliationDraft(
        account: _account(id: 'acc-1', name: 'Checking', liveBalanceMinor: 10000),
        targetBalanceMinor: 15000,
        date: DateTime.utc(2026, 12, 27),
      )!
          .copyWith(categoryId: 'cat-1', categoryName: 'ShouldBeOmitted');

      final localPayload = buildFireflyTransactionPayload(
        externalId: 'ext-rec',
        draft: draft,
      );
      expect(localPayload['apply_rules'], isFalse);
      expect(localPayload['fire_webhooks'], isFalse);
      final localSplit = (localPayload['transactions'] as List).single as Map<String, dynamic>;
      expect(localSplit.containsKey('category_id'), isFalse);
      expect(localSplit.containsKey('category_name'), isFalse);
      expect(localSplit.containsKey('source_id'), isFalse);
      expect(localSplit.containsKey('source_name'), isFalse);
      expect(localSplit['destination_id'], 'acc-1');

      final syncPayload = SyncMappers.buildTransactionCreateBody(
        tx: _txFromDraft('ext-rec', draft),
        externalId: 'ext-rec',
      );
      expect(syncPayload['apply_rules'], isFalse);
      expect(syncPayload['fire_webhooks'], isFalse);
      final syncSplit = (syncPayload['transactions'] as List).single as Map<String, dynamic>;
      expect(syncSplit.containsKey('category_name'), isFalse);
      expect(syncSplit.containsKey('source_id'), isFalse);
      expect(syncSplit.containsKey('source_name'), isFalse);

      final debitDraft = AccountBalanceCalculator.buildReconciliationDraft(
        account: _account(id: 'acc-1', name: 'Checking', liveBalanceMinor: 15000),
        targetBalanceMinor: 10000,
        date: DateTime.utc(2026, 12, 27),
      )!;
      final debitLocalSplit = (buildFireflyTransactionPayload(
        externalId: 'ext-rec-deb',
        draft: debitDraft,
      )['transactions'] as List)
          .single as Map<String, dynamic>;
      expect(debitLocalSplit.containsKey('destination_id'), isFalse);
      expect(debitLocalSplit.containsKey('destination_name'), isFalse);
      final debitSyncSplit = (SyncMappers.buildTransactionCreateBody(
        tx: _txFromDraft('ext-rec-deb', debitDraft),
        externalId: 'ext-rec-deb',
      )['transactions'] as List)
          .single as Map<String, dynamic>;
      expect(debitSyncSplit.containsKey('destination_id'), isFalse);
      expect(debitSyncSplit.containsKey('destination_name'), isFalse);

      final withdrawalTx = _txFromDraft(
        'ext-w',
        TransactionDraft(
          type: TransactionTypes.withdrawal,
          date: DateTime.utc(2026, 12, 27),
          amountMinor: 500,
          currencyCode: 'USD',
          currencySymbol: r'$',
          sourceId: 'acc-1',
          sourceName: 'Checking',
          description: 'Coffee',
        ),
      );
      expect(
        SyncMappers.buildTransactionCreateBody(
          tx: withdrawalTx,
          externalId: 'ext-w',
        )['apply_rules'],
        isTrue,
      );
    });

    test('pending reconciliation updates both delta calculators identically without affecting income/expense totals', () {
      final account = _account(id: 'acc-1', name: 'Checking', liveBalanceMinor: 10000);
      final addDraft = AccountBalanceCalculator.buildReconciliationDraft(
        account: account,
        targetBalanceMinor: 12500,
      )!;
      final subDraft = AccountBalanceCalculator.buildReconciliationDraft(
        account: account,
        targetBalanceMinor: 9000,
      )!;

      final addTx = _txFromDraft('rec-add', addDraft);
      final subTx = _txFromDraft('rec-sub', subDraft);

      final calcDeltas = AccountBalanceCalculator.computePendingDeltas([addTx, subTx]);
      expect(calcDeltas, <String, int>{'acc-1': 1500});

      final signedDeltas = <String, int>{};
      applySignedAccountDelta(signedDeltas, tx: addTx, multiplier: 1);
      applySignedAccountDelta(signedDeltas, tx: subTx, multiplier: 1);
      expect(signedDeltas, calcDeltas);

      final totals = AccountBalanceCalculator.computeAllTimeTotals(
        [addTx, subTx],
        primaryCurrencyCode: 'USD',
      );
      expect(totals.incomeMinor, 0);
      expect(totals.expenseMinor, 0);
    });
  });
}
