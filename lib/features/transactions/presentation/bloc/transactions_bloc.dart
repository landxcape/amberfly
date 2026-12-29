import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/usecases/create_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_editor_defaults_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_ledger_summary_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transaction_by_id_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/update_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/transactions_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransactionsBloc extends Bloc<TransactionsEvent, TransactionsState> {
  TransactionsBloc(
    this._getTransactions,
    this._getTransactionById,
    this._createTransaction,
    this._updateTransaction,
    this._deleteTransaction,
    this._getEditorDefaults,
    this._getLedgerSummary, {
    this.restoreTransaction,
  }) : super(const TransactionsState.initial()) {
    on<LoadLedgerEvent>(_onLoadLedger);
    on<RefreshLedgerEvent>(_onRefreshLedger);
    on<SearchChangedEvent>(_onSearchChanged);
    on<TypeFilterChangedEvent>(_onTypeFilterChanged);
    on<AccountFilterChangedEvent>(_onAccountFilterChanged);
    on<CategoryFilterChangedEvent>(_onCategoryFilterChanged);
    on<MonthFilterChangedEvent>(_onMonthFilterChanged);
    on<PendingOnlyFilterChangedEvent>(_onPendingOnlyFilterChanged);
    on<ClearFiltersEvent>(_onClearFilters);
    on<ToggleHideBalancesEvent>(_onToggleHideBalances);
    on<LoadEditorEvent>(_onLoadEditor);
    on<SaveTransactionEvent>(_onSaveTransaction);
    on<DeleteTransactionEvent>(_onDeleteTransaction);
    on<RestoreTransactionEvent>(_onRestoreTransaction);
    on<TransactionsEffectClearedEvent>(_onEffectCleared);
  }

  final GetTransactionsUseCase _getTransactions;
  final GetTransactionByIdUseCase _getTransactionById;
  final CreateTransactionUseCase _createTransaction;
  final UpdateTransactionUseCase _updateTransaction;
  final DeleteTransactionUseCase _deleteTransaction;
  final RestoreTransactionUseCase? restoreTransaction;
  final GetEditorDefaultsUseCase _getEditorDefaults;
  final GetLedgerSummaryUseCase _getLedgerSummary;
  int _querySeq = 0;

  Future<void> _onLoadLedger(
    LoadLedgerEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    emit(const TransactionsState.loading());
    const filter = TransactionFilter();
    await _reloadLedger(
      emit,
      filter: filter,
      hideBalances: event.initialHideBalances,
    );
  }

  Future<void> _onRefreshLedger(
    RefreshLedgerEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final filter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final hideBalances =
        current is TransactionsLoaded ? current.hideBalances : false;
    await _reloadLedger(
      emit,
      filter: filter,
      hideBalances: hideBalances,
      preserveExistingOnError: current is TransactionsLoaded,
    );
  }

  Future<void> _onSearchChanged(
    SearchChangedEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final baseFilter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final nextFilter = baseFilter.copyWith(query: event.query);
    await _applyFilter(emit, nextFilter);
  }

  Future<void> _onTypeFilterChanged(
    TypeFilterChangedEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final baseFilter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final nextFilter = baseFilter.copyWith(type: event.type);
    await _applyFilter(emit, nextFilter);
  }

  Future<void> _onAccountFilterChanged(
    AccountFilterChangedEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final baseFilter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final nextFilter = baseFilter.copyWith(accountId: event.accountId);
    await _applyFilter(emit, nextFilter);
  }

  Future<void> _onCategoryFilterChanged(
    CategoryFilterChangedEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final baseFilter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final nextFilter = baseFilter.copyWith(categoryId: event.categoryId);
    await _applyFilter(emit, nextFilter);
  }

  Future<void> _onMonthFilterChanged(
    MonthFilterChangedEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final baseFilter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final nextFilter = baseFilter.copyWith(month: event.month);
    await _applyFilter(emit, nextFilter);
  }

  Future<void> _onPendingOnlyFilterChanged(
    PendingOnlyFilterChangedEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    final baseFilter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final nextFilter = baseFilter.copyWith(pendingOnly: event.pendingOnly);
    await _applyFilter(emit, nextFilter);
  }

  Future<void> _onClearFilters(
    ClearFiltersEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    await _applyFilter(emit, const TransactionFilter());
  }

  void _onToggleHideBalances(
    ToggleHideBalancesEvent event,
    Emitter<TransactionsState> emit,
  ) {
    final current = state;
    if (current is TransactionsLoaded) {
      emit(current.copyWith(hideBalances: !current.hideBalances));
    }
  }

  Future<void> _onLoadEditor(
    LoadEditorEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final previous = state;
    emit(const TransactionsState.loading());

    final defaultsResult = await _getEditorDefaults();
    final defaults = defaultsResult.fold(
      (error) {
        emit(TransactionsState.failure(error));
        return null;
      },
      (data) => data,
    );
    if (defaults == null) return;

    TransactionEntity? editing;
    final sourceId =
        (event.transactionId != null && event.transactionId!.isNotEmpty)
            ? event.transactionId
            : (event.duplicateFromId != null &&
                    event.duplicateFromId!.isNotEmpty
                ? event.duplicateFromId
                : null);
    if (sourceId != null) {
      final txResult = await _getTransactionById(sourceId);
      final loaded = txResult.fold(
        (error) {
          emit(TransactionsState.failure(error));
          return null;
        },
        (data) => data,
      );
      if (loaded == null) return;
      editing = (event.duplicateFromId != null &&
              event.duplicateFromId!.isNotEmpty)
          ? loaded.copyWith(
              date: DateTime.now(),
            )
          : loaded;
    }

    if (previous is TransactionsLoaded) {
      emit(
        previous.copyWith(
          editorDefaults: defaults,
          editingTransaction: editing,
          isSubmitting: false,
          effect: null,
        ),
      );
    } else {
      emit(
        TransactionsState.loaded(
          editorDefaults: defaults,
          editingTransaction: editing,
        ),
      );
    }
  }

  Future<void> _onSaveTransaction(
    SaveTransactionEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    if (current is TransactionsLoaded && current.isSubmitting) return;
    final loaded = current is TransactionsLoaded
        ? current
        : const TransactionsLoaded();

    emit(
      loaded.copyWith(
        isSubmitting: true,
        effect: null,
      ),
    );

    final isEdit = event.transactionId != null && event.transactionId!.isNotEmpty;
    final result = isEdit
        ? await _updateTransaction(
            localId: event.transactionId!,
            draft: event.draft,
          )
        : await _createTransaction(event.draft);

    result.fold(
      (error) => emit(
        loaded.copyWith(
          isSubmitting: false,
          effect: TransactionsActionFailed(error),
        ),
      ),
      (saved) => emit(
        loaded.copyWith(
          isSubmitting: false,
          editingTransaction: saved,
          effect: const TransactionsSaved(),
        ),
      ),
    );
  }

  Future<void> _onDeleteTransaction(
    DeleteTransactionEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final current = state;
    if (current is TransactionsLoaded && current.isSubmitting) return;
    final loaded = current is TransactionsLoaded
        ? current
        : const TransactionsLoaded();

    emit(
      loaded.copyWith(
        isSubmitting: true,
        effect: null,
      ),
    );

    final result = await _deleteTransaction(event.localId);
    result.fold(
      (error) => emit(
        loaded.copyWith(
          isSubmitting: false,
          effect: TransactionsActionFailed(error),
        ),
      ),
      (_) {
        final nextList = loaded.transactions
            .where((tx) => tx.localId != event.localId)
            .toList();
        emit(
          loaded.copyWith(
            transactions: nextList,
            isSubmitting: false,
            effect: TransactionsDeleted(event.localId),
          ),
        );
      },
    );
  }

  Future<void> _onRestoreTransaction(
    RestoreTransactionEvent event,
    Emitter<TransactionsState> emit,
  ) async {
    final restore = restoreTransaction;
    if (restore == null) return;
    final current = state;
    final filter = current is TransactionsLoaded
        ? current.filter
        : const TransactionFilter();
    final hideBalances =
        current is TransactionsLoaded ? current.hideBalances : false;

    final result = await restore(event.localId);
    await result.fold(
      (error) async {
        if (current is TransactionsLoaded) {
          emit(current.copyWith(effect: TransactionsActionFailed(error)));
        }
      },
      (_) => _reloadLedger(
        emit,
        filter: filter,
        hideBalances: hideBalances,
        preserveExistingOnError: true,
      ),
    );
  }

  void _onEffectCleared(
    TransactionsEffectClearedEvent event,
    Emitter<TransactionsState> emit,
  ) {
    final current = state;
    if (current is TransactionsLoaded && current.effect != null) {
      emit(current.copyWith(effect: null));
    }
  }

  Future<void> _applyFilter(
    Emitter<TransactionsState> emit,
    TransactionFilter filter,
  ) async {
    final current = state;
    if (current is! TransactionsLoaded) {
      await _reloadLedger(emit, filter: filter, hideBalances: false);
      return;
    }

    final seq = ++_querySeq;
    final result = await _getTransactions(filter: filter);
    if (seq != _querySeq) return;
    final latest = state is TransactionsLoaded
        ? state as TransactionsLoaded
        : current;
    result.fold(
      (error) => emit(latest.copyWith(effect: TransactionsActionFailed(error))),
      (items) => emit(
        latest.copyWith(
          transactions: items,
          filter: filter,
          effect: null,
        ),
      ),
    );
  }

  Future<void> _reloadLedger(
    Emitter<TransactionsState> emit, {
    required TransactionFilter filter,
    required bool hideBalances,
    bool preserveExistingOnError = false,
  }) async {
    final seq = ++_querySeq;
    final txResult = await _getTransactions(filter: filter);
    if (seq != _querySeq) return;
    final summaryResult = await _getLedgerSummary();
    if (seq != _querySeq) return;

    txResult.fold(
      (error) {
        if (preserveExistingOnError && state is TransactionsLoaded) {
          emit(
            (state as TransactionsLoaded).copyWith(
              effect: TransactionsActionFailed(error),
            ),
          );
        } else {
          emit(TransactionsState.failure(error));
        }
      },
      (items) {
        final summary = summaryResult.fold((_) => null, (s) => s);
        emit(
          TransactionsState.loaded(
            transactions: items,
            summary: summary,
            filter: filter,
            hideBalances: hideBalances,
          ),
        );
      },
    );
  }
}
