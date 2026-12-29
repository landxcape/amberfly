import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transactions_state.freezed.dart';

sealed class TransactionsEffect {
  const TransactionsEffect();
}

final class TransactionsSaved extends TransactionsEffect {
  const TransactionsSaved();

  @override
  bool operator ==(Object other) => other is TransactionsSaved;

  @override
  int get hashCode => runtimeType.hashCode;
}

final class TransactionsDeleted extends TransactionsEffect {
  const TransactionsDeleted(this.localId);

  final String localId;

  @override
  bool operator ==(Object other) =>
      other is TransactionsDeleted && other.localId == localId;

  @override
  int get hashCode => Object.hash(runtimeType, localId);
}

final class TransactionsActionFailed extends TransactionsEffect {
  const TransactionsActionFailed(this.error);

  final AppError error;

  @override
  bool operator ==(Object other) =>
      other is TransactionsActionFailed && other.error == error;

  @override
  int get hashCode => Object.hash(runtimeType, error);
}

@freezed
sealed class TransactionsState with _$TransactionsState {
  const factory TransactionsState.initial() = TransactionsInitial;

  const factory TransactionsState.loading() = TransactionsLoading;

  const factory TransactionsState.loaded({
    @Default(<TransactionEntity>[]) List<TransactionEntity> transactions,
    LedgerSummary? summary,
    @Default(TransactionFilter()) TransactionFilter filter,
    @Default(false) bool hideBalances,
    EditorDefaults? editorDefaults,
    TransactionEntity? editingTransaction,
    @Default(false) bool isSubmitting,
    TransactionsEffect? effect,
  }) = TransactionsLoaded;

  const factory TransactionsState.failure(AppError error) = TransactionsFailure;
}
