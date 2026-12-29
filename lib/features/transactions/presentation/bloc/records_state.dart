import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:flutter/foundation.dart';

sealed class RecordsEffect {
  const RecordsEffect();
}

final class RecordsDeleted extends RecordsEffect {
  const RecordsDeleted(this.localId);

  final String localId;

  @override
  bool operator ==(Object other) =>
      other is RecordsDeleted && other.localId == localId;

  @override
  int get hashCode => Object.hash(runtimeType, localId);
}

final class RecordsRestored extends RecordsEffect {
  const RecordsRestored();

  @override
  bool operator ==(Object other) => other is RecordsRestored;

  @override
  int get hashCode => runtimeType.hashCode;
}

final class RecordsActionFailed extends RecordsEffect {
  const RecordsActionFailed(this.error);

  final AppError error;

  @override
  bool operator ==(Object other) =>
      other is RecordsActionFailed && other.error == error;

  @override
  int get hashCode => Object.hash(runtimeType, error);
}

sealed class RecordsState {
  const RecordsState();
}

final class RecordsInitial extends RecordsState {
  const RecordsInitial();
}

final class RecordsLoading extends RecordsState {
  const RecordsLoading();
}

final class RecordsFailure extends RecordsState {
  const RecordsFailure(this.error);

  final AppError error;

  @override
  bool operator ==(Object other) =>
      other is RecordsFailure && other.error == error;

  @override
  int get hashCode => Object.hash(runtimeType, error);
}

const Object _sentinel = Object();

final class RecordsLoaded extends RecordsState {
  const RecordsLoaded({
    required this.period,
    required this.loadedPeriod,
    this.swapDirection = 1,
    this.showTotal = true,
    this.carryOver = false,
    this.isRefreshing = false,
    this.isLoadingMore = false,
    this.isMutating = false,
    this.summary,
    this.transactions = const <TransactionEntity>[],
    this.hasMore = false,
    this.cursor,
    this.periodExpenseMinor = 0,
    this.periodIncomeMinor = 0,
    this.carryOverMinor = 0,
    this.effect,
  });

  final PeriodRange period;
  final PeriodRange loadedPeriod;
  final int swapDirection;
  final bool showTotal;
  final bool carryOver;
  final bool isRefreshing;
  final bool isLoadingMore;
  final bool isMutating;
  final LedgerSummary? summary;
  final List<TransactionEntity> transactions;
  final bool hasMore;
  final TransactionCursor? cursor;
  final int periodExpenseMinor;
  final int periodIncomeMinor;
  final int carryOverMinor;
  final RecordsEffect? effect;

  RecordsLoaded copyWith({
    PeriodRange? period,
    PeriodRange? loadedPeriod,
    int? swapDirection,
    bool? showTotal,
    bool? carryOver,
    bool? isRefreshing,
    bool? isLoadingMore,
    bool? isMutating,
    Object? summary = _sentinel,
    List<TransactionEntity>? transactions,
    bool? hasMore,
    Object? cursor = _sentinel,
    int? periodExpenseMinor,
    int? periodIncomeMinor,
    int? carryOverMinor,
    Object? effect = _sentinel,
  }) {
    return RecordsLoaded(
      period: period ?? this.period,
      loadedPeriod: loadedPeriod ?? this.loadedPeriod,
      swapDirection: swapDirection ?? this.swapDirection,
      showTotal: showTotal ?? this.showTotal,
      carryOver: carryOver ?? this.carryOver,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isMutating: isMutating ?? this.isMutating,
      summary: identical(summary, _sentinel)
          ? this.summary
          : summary as LedgerSummary?,
      transactions: transactions ?? this.transactions,
      hasMore: hasMore ?? this.hasMore,
      cursor: identical(cursor, _sentinel)
          ? this.cursor
          : cursor as TransactionCursor?,
      periodExpenseMinor: periodExpenseMinor ?? this.periodExpenseMinor,
      periodIncomeMinor: periodIncomeMinor ?? this.periodIncomeMinor,
      carryOverMinor: carryOverMinor ?? this.carryOverMinor,
      effect: identical(effect, _sentinel)
          ? this.effect
          : effect as RecordsEffect?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RecordsLoaded &&
        other.period == period &&
        other.loadedPeriod == loadedPeriod &&
        other.swapDirection == swapDirection &&
        other.showTotal == showTotal &&
        other.carryOver == carryOver &&
        other.isRefreshing == isRefreshing &&
        other.isLoadingMore == isLoadingMore &&
        other.isMutating == isMutating &&
        other.summary == summary &&
        listEquals(other.transactions, transactions) &&
        other.hasMore == hasMore &&
        other.cursor == cursor &&
        other.periodExpenseMinor == periodExpenseMinor &&
        other.periodIncomeMinor == periodIncomeMinor &&
        other.carryOverMinor == carryOverMinor &&
        other.effect == effect;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        period,
        loadedPeriod,
        swapDirection,
        showTotal,
        carryOver,
        isRefreshing,
        isLoadingMore,
        isMutating,
        summary,
        Object.hashAll(transactions),
        hasMore,
        cursor,
        periodExpenseMinor,
        periodIncomeMinor,
        carryOverMinor,
        effect,
      ]);
}
