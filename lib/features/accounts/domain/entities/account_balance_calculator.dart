import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';

/// Original remote transaction fields captured before an offline edit.
typedef PreviousTxSnapshot = ({
  String type,
  int amountMinor,
  String? sourceId,
  String? destinationId,
});

/// Pure integer minor-unit calculations for pending transaction deltas
/// and net worth summaries.
class AccountBalanceCalculator {
  const AccountBalanceCalculator._();

  /// Computes per-account pending balance deltas from local unsynced transactions.
  ///
  /// - `pending_create` / `failed` without remoteId: applies the transaction delta.
  /// - `pending_delete`: reverses the transaction delta because the remote balance still includes it.
  /// - `pending_update` / `failed` with remoteId: when [previousByLocalId] has an entry
  ///   for the transaction, reverses the previous delta and applies the current delta.
  /// - `synced` or non-pending deleted rows: ignored.
  static Map<String, int> computePendingDeltas(
    List<Transaction> transactions, {
    Map<String, PreviousTxSnapshot>? previousByLocalId,
  }) {
    final deltas = <String, int>{};

    for (final tx in transactions) {
      if (tx.syncState == SyncStates.synced) continue;
      if (tx.isDeleted && tx.syncState != SyncStates.pendingDelete) continue;

      final isUpdate = tx.syncState == SyncStates.pendingUpdate ||
          (tx.syncState == SyncStates.failed &&
              tx.remoteId != null &&
              tx.remoteId!.isNotEmpty);

      if (isUpdate) {
        final prev = previousByLocalId?[tx.localId];
        if (prev == null) continue;
        _applyDelta(
          deltas,
          type: prev.type,
          amountMinor: prev.amountMinor,
          sourceId: prev.sourceId,
          destinationId: prev.destinationId,
          sign: -1,
        );
        _applyDelta(
          deltas,
          type: tx.type,
          amountMinor: tx.amountMinor,
          sourceId: tx.sourceId,
          destinationId: tx.destinationId,
          sign: 1,
        );
        continue;
      }

      final sign = _deltaSign(tx);
      if (sign == 0) continue;

      _applyDelta(
        deltas,
        type: tx.type,
        amountMinor: tx.amountMinor,
        sourceId: tx.sourceId,
        destinationId: tx.destinationId,
        sign: sign,
      );
    }

    return deltas;
  }

  static void _applyDelta(
    Map<String, int> deltas, {
    required String type,
    required int amountMinor,
    required String? sourceId,
    required String? destinationId,
    required int sign,
  }) {
    final amount = amountMinor.abs() * sign;

    switch (type) {
      case TransactionTypes.deposit:
        if (destinationId != null && destinationId.isNotEmpty) {
          deltas[destinationId] = (deltas[destinationId] ?? 0) + amount;
        }
      case TransactionTypes.withdrawal:
        if (sourceId != null && sourceId.isNotEmpty) {
          deltas[sourceId] = (deltas[sourceId] ?? 0) - amount;
        }
      case TransactionTypes.transfer:
      case TransactionTypes.reconciliation:
        if (sourceId != null && sourceId.isNotEmpty) {
          deltas[sourceId] = (deltas[sourceId] ?? 0) - amount;
        }
        if (destinationId != null && destinationId.isNotEmpty) {
          deltas[destinationId] = (deltas[destinationId] ?? 0) + amount;
        }
    }
  }

  /// Builds a native Firefly III `reconciliation` draft for adjusting an
  /// `asset` account balance to [targetBalanceMinor].
  /// Returns `null` when the account is ineligible, delta is zero, or delta exceeds API limits.
  static TransactionDraft? buildReconciliationDraft({
    required AccountEntity account,
    required int targetBalanceMinor,
    String? note,
    DateTime? date,
  }) {
    if (account.type != FireflyAccountTypes.asset) {
      return null;
    }

    final delta = targetBalanceMinor - account.liveBalanceMinor;
    if (delta == 0) return null;
    if (!FireflyTextUtils.isAmountWithinLimit(
      delta.abs(),
      decimalPlaces: account.currencyDecimalPlaces,
    )) {
      return null;
    }

    final counterpartyName =
        '${account.name} reconciliation (${account.currencyCode})';
    final clampedNote = note != null ? FireflyTextUtils.clampNotes(note) : '';
    final hasNote = clampedNote.isNotEmpty;
    final defaultDescription =
        delta > 0 ? 'Balance Adjustment Income' : 'Balance Adjustment';
    final description = hasNote
        ? FireflyTextUtils.clampDescription(clampedNote)
        : defaultDescription;

    return TransactionDraft(
      type: TransactionTypes.reconciliation,
      date: date ?? DateTime.now(),
      amountMinor: delta.abs(),
      currencyId: account.currencyId,
      currencyCode: account.currencyCode,
      currencySymbol: account.currencySymbol,
      currencyDecimalPlaces: account.currencyDecimalPlaces,
      // Leave counterparty ID strictly null — Firefly resolves or creates
      // `<Account> reconciliation (<CODE>)` server-side by name.
      sourceId: delta < 0 ? account.id : null,
      sourceName: delta < 0 ? account.name : counterpartyName,
      sourceType: delta < 0 ? account.type : 'reconciliation',
      destinationId: delta > 0 ? account.id : null,
      destinationName: delta > 0 ? account.name : counterpartyName,
      destinationType: delta > 0 ? account.type : 'reconciliation',
      description: description,
      notes: hasNote ? clampedNote : null,
      reconciled: true,
    );
  }

  /// Returns IDs of balance-holding accounts (`asset`, `cash`, `liability`, etc.)
  /// with `include_net_worth == false`. Expense and revenue counterparty accounts
  /// always carry `include_net_worth: false` in Firefly III and must never be excluded.
  static Set<String> excludedBalanceAccountIds(List<Account> accounts) {
    return accounts
        .where(
          (a) =>
              !a.includeNetWorth &&
              a.type != FireflyAccountTypes.expense &&
              a.type != FireflyAccountTypes.revenue,
        )
        .map((a) => a.id)
        .toSet();
  }

  /// Computes all-time expense and income totals from non-deleted transactions
  /// matching [primaryCurrencyCode] or carrying a converted `pcAmountMinor`.
  /// Skips transactions touching any account in [excludedAccountIds]
  /// (`include_net_worth == false`) so totals stay aligned with the Net worth card.
  static ({int expenseMinor, int incomeMinor}) computeAllTimeTotals(
    List<Transaction> transactions, {
    String? primaryCurrencyCode,
    Set<String> excludedAccountIds = const <String>{},
  }) {
    var expense = 0;
    var income = 0;

    for (final tx in transactions) {
      if (tx.isDeleted) continue;
      if (tx.type != TransactionTypes.withdrawal && tx.type != TransactionTypes.deposit) {
        continue;
      }
      if (excludedAccountIds.isNotEmpty) {
        final src = tx.sourceId?.trim();
        final dst = tx.destinationId?.trim();
        if ((src != null && excludedAccountIds.contains(src)) ||
            (dst != null && excludedAccountIds.contains(dst))) {
          continue;
        }
      }

      final int? minor;
      if (tx.pcAmountMinor != null) {
        minor = tx.pcAmountMinor!.abs();
      } else if (primaryCurrencyCode == null ||
          primaryCurrencyCode.isEmpty ||
          tx.currencyCode == primaryCurrencyCode) {
        minor = tx.amountMinor.abs();
      } else {
        minor = null;
      }

      if (minor == null) continue;
      if (tx.type == TransactionTypes.withdrawal) {
        expense += minor;
      } else {
        income += minor;
      }
    }

    return (expenseMinor: expense, incomeMinor: income);
  }

  /// Computes the aggregate summary across active accounts.
  static AccountsSummaryEntity computeSummary({
    required List<AccountEntity> accounts,
    int allTimeExpenseMinor = 0,
    int allTimeIncomeMinor = 0,
  }) {
    var netWorth = 0;

    for (final account in accounts) {
      if (!account.active) continue;

      final isNetWorthType = account.type == FireflyAccountTypes.asset ||
          account.type == FireflyAccountTypes.cash ||
          account.type == FireflyAccountTypes.liability ||
          account.type == FireflyAccountTypes.liabilities;
      if (account.includeNetWorth && isNetWorthType) {
        netWorth += account.liveBalanceMinor;
      }
    }

    final currency = _resolveDisplayCurrency(accounts);

    return AccountsSummaryEntity(
      netWorthMinor: netWorth,
      allTimeExpenseMinor: allTimeExpenseMinor,
      allTimeIncomeMinor: allTimeIncomeMinor,
      currencyCode: currency.$1,
      currencySymbol: currency.$2,
      decimalPlaces: currency.$3,
      accounts: accounts,
    );
  }

  static int _deltaSign(Transaction tx) {
    if (tx.syncState == SyncStates.pendingDelete) {
      return -1;
    }
    if (tx.syncState == SyncStates.pendingCreate ||
        (tx.syncState == SyncStates.failed && (tx.remoteId == null || tx.remoteId!.isEmpty))) {
      return 1;
    }
    return 0;
  }

  static (String, String, int) _resolveDisplayCurrency(List<AccountEntity> accounts) {
    for (final a in accounts) {
      final pCode = a.primaryCurrencyCode;
      if (pCode != null && pCode.isNotEmpty) {
        return (
          pCode,
          a.primaryCurrencySymbol ?? pCode,
          a.primaryCurrencyDecimalPlaces ?? a.currencyDecimalPlaces,
        );
      }
    }
    for (final a in accounts) {
      if (a.type == FireflyAccountTypes.asset || a.type == FireflyAccountTypes.cash) {
        return (a.currencyCode, a.currencySymbol, a.currencyDecimalPlaces);
      }
    }
    if (accounts.isNotEmpty) {
      final first = accounts.first;
      return (first.currencyCode, first.currencySymbol, first.currencyDecimalPlaces);
    }
    return ('USD', r'$', 2);
  }
}
