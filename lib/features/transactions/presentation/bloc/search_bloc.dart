import 'dart:async';

import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/features/transactions/domain/entities/budget_option.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(
    this._getTransactions,
    this._deleteTransaction,
    this._restoreTransaction, {
    TransactionsRepository? transactionsRepository,
    this.debounceDuration = AppMotion.searchDebounce,
  })  : _transactionsRepo = transactionsRepository,
        super(const SearchState()) {
    on<SearchStarted>(_onStarted);
    on<SearchQueryChanged>(_onQueryChanged);
    on<SearchDebouncedTriggered>(_onDebouncedTriggered);
    on<SearchTypeToggled>(_onTypeToggled);
    on<SearchPendingToggled>(_onPendingToggled);
    on<SearchBudgetFilterChanged>(_onBudgetFilterChanged);
    on<SearchTagFilterChanged>(_onTagFilterChanged);
    on<SearchUnbudgetedToggled>(_onUnbudgetedToggled);
    on<SearchCategoryCleared>(_onCategoryCleared);
    on<SearchDateCleared>(_onDateCleared);
    on<SearchAllCleared>(_onAllCleared);
    on<SearchRefreshed>(_onRefreshed);
    on<SearchDeleteRequested>(_onDelete);
    on<SearchRestoreRequested>(_onRestore);
    on<SearchEffectCleared>(_onEffectCleared);
  }

  final GetTransactionsUseCase _getTransactions;
  final DeleteTransactionUseCase _deleteTransaction;
  final RestoreTransactionUseCase _restoreTransaction;
  final TransactionsRepository? _transactionsRepo;
  final Duration debounceDuration;

  Timer? _debounce;
  int _searchSeq = 0;

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }

  Future<void> _onStarted(
    SearchStarted event,
    Emitter<SearchState> emit,
  ) async {
    final categoryId =
        (event.initialCategoryId != null && event.initialCategoryId!.isNotEmpty)
            ? event.initialCategoryId
            : null;
    final rawBudgetId =
        (event.initialBudgetId != null && event.initialBudgetId!.isNotEmpty)
            ? event.initialBudgetId
            : null;
    final budgetId = event.initialUnbudgetedOnly ? null : rawBudgetId;
    final tag = (event.initialTag != null && event.initialTag!.trim().isNotEmpty)
        ? event.initialTag!.trim()
        : null;

    var budgets = state.budgets;
    var availableTags = state.availableTags;
    final repo = _transactionsRepo;
    if (repo != null) {
      final result = await repo.getBudgets();
      budgets = result.fold(
        (_) => const <EditorBudgetOption>[],
        (items) => items,
      );
      final tagsResult = await repo.getTags();
      availableTags = tagsResult.fold(
        (_) => const <String>[],
        (items) => items,
      );
    }

    final next = state.copyWith(
      categoryFilter: categoryId,
      budgetFilter: budgetId,
      tagFilter: tag,
      unbudgetedOnly: event.initialUnbudgetedOnly,
      budgets: budgets,
      availableTags: availableTags,
      startDateFilter: event.initialStartDate,
      endDateFilter: event.initialEndDate,
    );
    emit(next);
    if (next.hasQueryOrFilter) {
      await _runSearch(emit, next);
    }
  }

  void _onQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) {
    emit(state.copyWith(query: event.query));
    _debounce?.cancel();
    _debounce = Timer(debounceDuration, () {
      if (!isClosed) add(const SearchDebouncedTriggered());
    });
  }

  Future<void> _onDebouncedTriggered(
    SearchDebouncedTriggered event,
    Emitter<SearchState> emit,
  ) async {
    await _runSearch(emit, state);
  }

  Future<void> _onTypeToggled(
    SearchTypeToggled event,
    Emitter<SearchState> emit,
  ) async {
    final nextType = state.typeFilter == event.type ? null : event.type;
    final next = state.copyWith(typeFilter: nextType);
    emit(next);
    await _runSearch(emit, next);
  }

  Future<void> _onPendingToggled(
    SearchPendingToggled event,
    Emitter<SearchState> emit,
  ) async {
    final next = state.copyWith(pendingOnly: !state.pendingOnly);
    emit(next);
    await _runSearch(emit, next);
  }

  Future<void> _onBudgetFilterChanged(
    SearchBudgetFilterChanged event,
    Emitter<SearchState> emit,
  ) async {
    final nextBudgetId =
        (event.budgetId != null && event.budgetId!.isNotEmpty)
            ? event.budgetId
            : null;
    final next = state.copyWith(
      budgetFilter: nextBudgetId,
      unbudgetedOnly: nextBudgetId != null ? false : state.unbudgetedOnly,
    );
    emit(next);
    await _runSearch(emit, next);
  }

  Future<void> _onTagFilterChanged(
    SearchTagFilterChanged event,
    Emitter<SearchState> emit,
  ) async {
    final trimmed = event.tag?.trim();
    final nextTag = (trimmed != null && trimmed.isNotEmpty) ? trimmed : null;
    final next = state.copyWith(tagFilter: nextTag);
    emit(next);
    await _runSearch(emit, next);
  }

  Future<void> _onUnbudgetedToggled(
    SearchUnbudgetedToggled event,
    Emitter<SearchState> emit,
  ) async {
    final next = state.copyWith(
      unbudgetedOnly: event.unbudgetedOnly,
      budgetFilter: event.unbudgetedOnly ? null : state.budgetFilter,
    );
    emit(next);
    await _runSearch(emit, next);
  }

  Future<void> _onCategoryCleared(
    SearchCategoryCleared event,
    Emitter<SearchState> emit,
  ) async {
    final next = state.copyWith(categoryFilter: null);
    emit(next);
    await _runSearch(emit, next);
  }

  Future<void> _onDateCleared(
    SearchDateCleared event,
    Emitter<SearchState> emit,
  ) async {
    final next = state.copyWith(
      startDateFilter: null,
      endDateFilter: null,
    );
    emit(next);
    await _runSearch(emit, next);
  }

  void _onAllCleared(
    SearchAllCleared event,
    Emitter<SearchState> emit,
  ) {
    _searchSeq++;
    _debounce?.cancel();
    emit(
      SearchState(
        budgets: state.budgets,
        availableTags: state.availableTags,
      ),
    );
  }

  Future<void> _onRefreshed(
    SearchRefreshed event,
    Emitter<SearchState> emit,
  ) async {
    await _runSearch(emit, state);
  }

  Future<void> _onDelete(
    SearchDeleteRequested event,
    Emitter<SearchState> emit,
  ) async {
    final result = await _deleteTransaction(event.localId);
    final err = result.fold((e) => e, (_) => null);
    if (err != null) {
      emit(state.copyWith(effect: SearchActionFailed(err)));
      return;
    }

    await _runSearch(emit, state, effectAfterLoad: SearchDeleted(event.localId));
  }

  Future<void> _onRestore(
    SearchRestoreRequested event,
    Emitter<SearchState> emit,
  ) async {
    final result = await _restoreTransaction(event.localId);
    final err = result.fold((e) => e, (_) => null);
    if (err != null) {
      emit(state.copyWith(effect: SearchActionFailed(err)));
      return;
    }

    await _runSearch(emit, state);
  }

  void _onEffectCleared(
    SearchEffectCleared event,
    Emitter<SearchState> emit,
  ) {
    if (state.effect != null) {
      emit(state.copyWith(effect: null));
    }
  }

  Future<void> _runSearch(
    Emitter<SearchState> emit,
    SearchState target, {
    SearchEffect? effectAfterLoad,
  }) async {
    final seq = ++_searchSeq;
    if (!target.hasQueryOrFilter) {
      emit(
        target.copyWith(
          isLoading: false,
          error: null,
          results: const <TransactionEntity>[],
          effect: effectAfterLoad,
        ),
      );
      return;
    }

    emit(target.copyWith(isLoading: true, error: null));

    final result = await _getTransactions(
      filter: TransactionFilter(
        query: target.query.trim().isEmpty ? null : target.query.trim(),
        type: target.typeFilter,
        categoryId: target.categoryFilter,
        budgetId: target.budgetFilter,
        tag: target.tagFilter,
        unbudgetedOnly: target.unbudgetedOnly,
        startDate: target.startDateFilter,
        endDate: target.endDateFilter,
        pendingOnly: target.pendingOnly,
      ),
    );

    if (seq != _searchSeq) return;
    result.fold(
      (err) => emit(
        state.copyWith(
          isLoading: false,
          error: err,
          effect: effectAfterLoad,
        ),
      ),
      (items) => emit(
        state.copyWith(
          isLoading: false,
          error: null,
          results: items,
          effect: effectAfterLoad,
        ),
      ),
    );
  }
}
