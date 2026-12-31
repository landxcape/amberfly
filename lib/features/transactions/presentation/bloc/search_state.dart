import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:flutter/foundation.dart';

sealed class SearchEffect {
  const SearchEffect();
}

final class SearchDeleted extends SearchEffect {
  const SearchDeleted(this.localId);

  final String localId;

  @override
  bool operator ==(Object other) =>
      other is SearchDeleted && other.localId == localId;

  @override
  int get hashCode => Object.hash(runtimeType, localId);
}

final class SearchActionFailed extends SearchEffect {
  const SearchActionFailed(this.error);

  final AppError error;

  @override
  bool operator ==(Object other) =>
      other is SearchActionFailed && other.error == error;

  @override
  int get hashCode => Object.hash(runtimeType, error);
}

const Object _searchSentinel = Object();

final class SearchState {
  const SearchState({
    this.query = '',
    this.typeFilter,
    this.categoryFilter,
    this.budgetFilter,
    this.tagFilter,
    this.unbudgetedOnly = false,
    this.budgets = const <EditorBudgetOption>[],
    this.availableTags = const <String>[],
    this.startDateFilter,
    this.endDateFilter,
    this.pendingOnly = false,
    this.isLoading = false,
    this.error,
    this.results = const <TransactionEntity>[],
    this.effect,
  });

  final String query;
  final String? typeFilter;
  final String? categoryFilter;
  final String? budgetFilter;
  final String? tagFilter;
  final bool unbudgetedOnly;
  final List<EditorBudgetOption> budgets;
  final List<String> availableTags;
  final DateTime? startDateFilter;
  final DateTime? endDateFilter;
  final bool pendingOnly;
  final bool isLoading;
  final AppError? error;
  final List<TransactionEntity> results;
  final SearchEffect? effect;

  bool get hasQueryOrFilter =>
      query.trim().isNotEmpty ||
      typeFilter != null ||
      categoryFilter != null ||
      budgetFilter != null ||
      tagFilter != null ||
      unbudgetedOnly ||
      startDateFilter != null ||
      endDateFilter != null ||
      pendingOnly;

  SearchState copyWith({
    String? query,
    Object? typeFilter = _searchSentinel,
    Object? categoryFilter = _searchSentinel,
    Object? budgetFilter = _searchSentinel,
    Object? tagFilter = _searchSentinel,
    bool? unbudgetedOnly,
    List<EditorBudgetOption>? budgets,
    List<String>? availableTags,
    Object? startDateFilter = _searchSentinel,
    Object? endDateFilter = _searchSentinel,
    bool? pendingOnly,
    bool? isLoading,
    Object? error = _searchSentinel,
    List<TransactionEntity>? results,
    Object? effect = _searchSentinel,
  }) {
    return SearchState(
      query: query ?? this.query,
      typeFilter: identical(typeFilter, _searchSentinel)
          ? this.typeFilter
          : typeFilter as String?,
      categoryFilter: identical(categoryFilter, _searchSentinel)
          ? this.categoryFilter
          : categoryFilter as String?,
      budgetFilter: identical(budgetFilter, _searchSentinel)
          ? this.budgetFilter
          : budgetFilter as String?,
      tagFilter: identical(tagFilter, _searchSentinel)
          ? this.tagFilter
          : tagFilter as String?,
      unbudgetedOnly: unbudgetedOnly ?? this.unbudgetedOnly,
      budgets: budgets ?? this.budgets,
      availableTags: availableTags ?? this.availableTags,
      startDateFilter: identical(startDateFilter, _searchSentinel)
          ? this.startDateFilter
          : startDateFilter as DateTime?,
      endDateFilter: identical(endDateFilter, _searchSentinel)
          ? this.endDateFilter
          : endDateFilter as DateTime?,
      pendingOnly: pendingOnly ?? this.pendingOnly,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _searchSentinel) ? this.error : error as AppError?,
      results: results ?? this.results,
      effect: identical(effect, _searchSentinel)
          ? this.effect
          : effect as SearchEffect?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SearchState &&
        other.query == query &&
        other.typeFilter == typeFilter &&
        other.categoryFilter == categoryFilter &&
        other.budgetFilter == budgetFilter &&
        other.tagFilter == tagFilter &&
        other.unbudgetedOnly == unbudgetedOnly &&
        listEquals(other.budgets, budgets) &&
        listEquals(other.availableTags, availableTags) &&
        other.startDateFilter == startDateFilter &&
        other.endDateFilter == endDateFilter &&
        other.pendingOnly == pendingOnly &&
        other.isLoading == isLoading &&
        other.error == error &&
        listEquals(other.results, results) &&
        other.effect == effect;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        query,
        typeFilter,
        categoryFilter,
        budgetFilter,
        tagFilter,
        unbudgetedOnly,
        Object.hashAll(budgets),
        Object.hashAll(availableTags),
        startDateFilter,
        endDateFilter,
        pendingOnly,
        isLoading,
        error,
        Object.hashAll(results),
        effect,
      ]);
}
