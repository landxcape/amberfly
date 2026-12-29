import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transactions_event.freezed.dart';

@freezed
sealed class TransactionsEvent with _$TransactionsEvent {
  const factory TransactionsEvent.loadLedger({
    @Default(false) bool initialHideBalances,
  }) = LoadLedgerEvent;

  const factory TransactionsEvent.refreshLedger() = RefreshLedgerEvent;

  const factory TransactionsEvent.searchChanged(String query) =
      SearchChangedEvent;

  const factory TransactionsEvent.typeFilterChanged(String? type) =
      TypeFilterChangedEvent;

  const factory TransactionsEvent.accountFilterChanged(String? accountId) =
      AccountFilterChangedEvent;

  const factory TransactionsEvent.categoryFilterChanged(String? categoryId) =
      CategoryFilterChangedEvent;

  const factory TransactionsEvent.monthFilterChanged(DateTime? month) =
      MonthFilterChangedEvent;

  const factory TransactionsEvent.pendingOnlyFilterChanged(bool pendingOnly) =
      PendingOnlyFilterChangedEvent;

  const factory TransactionsEvent.clearFilters() = ClearFiltersEvent;

  const factory TransactionsEvent.toggleHideBalances() =
      ToggleHideBalancesEvent;

  const factory TransactionsEvent.loadEditor({
    String? transactionId,
    String? duplicateFromId,
  }) = LoadEditorEvent;

  const factory TransactionsEvent.saveTransaction({
    String? transactionId,
    required TransactionDraft draft,
  }) = SaveTransactionEvent;

  const factory TransactionsEvent.deleteTransaction(String localId) =
      DeleteTransactionEvent;

  const factory TransactionsEvent.restoreTransaction(String localId) =
      RestoreTransactionEvent;

  const factory TransactionsEvent.effectCleared() =
      TransactionsEffectClearedEvent;
}
