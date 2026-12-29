import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/domain/usecases/delete_transaction_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_ledger_summary_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_prior_net_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/get_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/usecases/restore_transaction_usecase.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecordsBloc extends Bloc<RecordsEvent, RecordsState> {
  RecordsBloc(
    this._getTransactions,
    this._getLedgerSummary,
    this._getPriorNet,
    this._deleteTransaction,
    this._restoreTransaction, {
    TransactionsRepository? transactionsRepository,
  })  : _transactionsRepo = transactionsRepository,
        super(const RecordsInitial()) {
    on<RecordsStarted>(_onStarted);
    on<RecordsRefreshed>(_onRefreshed);
    on<RecordsLoadMoreRequested>(_onLoadMore);
    on<RecordsPeriodShifted>(_onPeriodShifted);
    on<RecordsPeriodSelected>(_onPeriodSelected);
    on<RecordsJumpToCurrentRequested>(_onJumpToCurrent);
    on<RecordsDisplayOptionsChanged>(_onDisplayOptionsChanged);
    on<RecordsDeleteRequested>(_onDelete);
    on<RecordsRestoreRequested>(_onRestore);
    on<RecordsEffectCleared>(_onEffectCleared);
  }

  static const int pageSize = 50;

  final GetTransactionsUseCase _getTransactions;
  final GetLedgerSummaryUseCase _getLedgerSummary;
  final GetPriorNetUseCase _getPriorNet;
  final DeleteTransactionUseCase _deleteTransaction;
  final RestoreTransactionUseCase _restoreTransaction;
  final TransactionsRepository? _transactionsRepo;

  int _loadSeq = 0;
  PeriodRange _period = PeriodRange.forMode(PeriodMode.monthly, DateTime.now());
  int _swapDirection = 1;
  bool _showTotal = true;
  bool _carryOver = false;

  Future<void> _onStarted(
    RecordsStarted event,
    Emitter<RecordsState> emit,
  ) async {
    emit(const RecordsLoading());
    final repo = _transactionsRepo;
    if (repo != null) {
      final prefsRes = await repo.getRecordsDisplayPrefs();
      prefsRes.fold((_) {}, (prefs) {
        _period = PeriodRange.forMode(prefs.mode, DateTime.now());
        _showTotal = prefs.showTotal;
        _carryOver = prefs.carryOver;
      });
    }
    await _loadPeriod(emit, showSpinner: true);
  }

  Future<void> _onRefreshed(
    RecordsRefreshed event,
    Emitter<RecordsState> emit,
  ) async {
    final current = state;
    await _loadPeriod(emit, showSpinner: current is! RecordsLoaded);
  }

  Future<void> _onLoadMore(
    RecordsLoadMoreRequested event,
    Emitter<RecordsState> emit,
  ) async {
    final current = state;
    if (current is! RecordsLoaded ||
        current.isLoadingMore ||
        !current.hasMore ||
        current.cursor == null) {
      return;
    }

    final seq = _loadSeq;
    emit(current.copyWith(isLoadingMore: true));

    final result = await _getTransactions(
      filter: TransactionFilter(
        startDate: _period.start,
        endDate: _period.endExclusive,
        limit: pageSize,
        cursor: current.cursor,
      ),
    );
    if (seq != _loadSeq) return;

    final latest = state is RecordsLoaded ? state as RecordsLoaded : current;
    result.fold(
      (err) => emit(
        latest.copyWith(
          isLoadingMore: false,
          effect: RecordsActionFailed(err),
        ),
      ),
      (more) {
        final merged = <TransactionEntity>[...latest.transactions, ...more];
        emit(
          latest.copyWith(
            isLoadingMore: false,
            transactions: merged,
            hasMore: more.length >= pageSize,
            cursor: merged.isNotEmpty
                ? TransactionCursor(
                    date: merged.last.date,
                    createdAt: merged.last.createdAt,
                    localId: merged.last.localId,
                  )
                : null,
          ),
        );
      },
    );
  }

  Future<void> _onPeriodShifted(
    RecordsPeriodShifted event,
    Emitter<RecordsState> emit,
  ) async {
    if (event.delta > 0 && !_period.canShiftNext()) return;
    await _setPeriod(emit, _period.shift(event.delta));
  }

  Future<void> _onPeriodSelected(
    RecordsPeriodSelected event,
    Emitter<RecordsState> emit,
  ) async {
    await _setPeriod(emit, event.period);
  }

  Future<void> _onJumpToCurrent(
    RecordsJumpToCurrentRequested event,
    Emitter<RecordsState> emit,
  ) async {
    await _setPeriod(emit, PeriodRange.forMode(_period.mode, DateTime.now()));
  }

  Future<void> _onDisplayOptionsChanged(
    RecordsDisplayOptionsChanged event,
    Emitter<RecordsState> emit,
  ) async {
    _period = PeriodRange.forMode(event.mode, _period.anchor);
    _showTotal = event.showTotal;
    _carryOver = event.carryOver;

    final current = state;
    if (current is RecordsLoaded) {
      emit(
        current.copyWith(
          period: _period,
          showTotal: _showTotal,
          carryOver: _carryOver,
          isRefreshing: true,
        ),
      );
    }

    final repo = _transactionsRepo;
    if (repo != null) {
      await repo.setRecordsDisplayPrefs(
        mode: event.mode,
        showTotal: event.showTotal,
        carryOver: event.carryOver,
      );
    }
    await _loadPeriod(emit, showSpinner: false);
  }

  Future<void> _onDelete(
    RecordsDeleteRequested event,
    Emitter<RecordsState> emit,
  ) async {
    final current = state;
    if (current is! RecordsLoaded || current.isMutating) return;
    emit(current.copyWith(isMutating: true, effect: null));

    final result = await _deleteTransaction(event.localId);
    final err = result.fold((e) => e, (_) => null);
    if (err != null) {
      final latest = state is RecordsLoaded ? state as RecordsLoaded : current;
      emit(
        latest.copyWith(
          isMutating: false,
          effect: RecordsActionFailed(err),
        ),
      );
      return;
    }

    await _loadPeriod(
      emit,
      showSpinner: false,
      effectAfterLoad: RecordsDeleted(event.localId),
    );
  }

  Future<void> _onRestore(
    RecordsRestoreRequested event,
    Emitter<RecordsState> emit,
  ) async {
    final current = state;
    if (current is! RecordsLoaded || current.isMutating) return;
    emit(current.copyWith(isMutating: true, effect: null));

    final result = await _restoreTransaction(event.localId);
    final err = result.fold((e) => e, (_) => null);
    if (err != null) {
      final latest = state is RecordsLoaded ? state as RecordsLoaded : current;
      emit(
        latest.copyWith(
          isMutating: false,
          effect: RecordsActionFailed(err),
        ),
      );
      return;
    }

    await _loadPeriod(
      emit,
      showSpinner: false,
      effectAfterLoad: const RecordsRestored(),
    );
  }

  void _onEffectCleared(
    RecordsEffectCleared event,
    Emitter<RecordsState> emit,
  ) {
    final current = state;
    if (current is RecordsLoaded && current.effect != null) {
      emit(current.copyWith(effect: null));
    }
  }

  Future<void> _setPeriod(
    Emitter<RecordsState> emit,
    PeriodRange next,
  ) async {
    final oldAnchor = _period.start ?? _period.anchor;
    final newAnchor = next.start ?? next.anchor;
    if (newAnchor != oldAnchor) {
      _swapDirection = newAnchor.isAfter(oldAnchor) ? 1 : -1;
    }
    _period = next;

    final current = state;
    if (current is RecordsLoaded) {
      emit(
        current.copyWith(
          period: _period,
          swapDirection: _swapDirection,
          isRefreshing: true,
        ),
      );
    }
    await _loadPeriod(emit, showSpinner: false);
  }

  Future<void> _loadPeriod(
    Emitter<RecordsState> emit, {
    required bool showSpinner,
    RecordsEffect? effectAfterLoad,
  }) async {
    final seq = ++_loadSeq;
    final targetPeriod = _period;
    final targetSwapDirection = _swapDirection;
    final targetShowTotal = _showTotal;
    final targetCarryOver = _carryOver;

    final previous = state;
    if (showSpinner) {
      emit(const RecordsLoading());
    } else if (previous is RecordsLoaded && !previous.isRefreshing) {
      emit(previous.copyWith(isRefreshing: true, isLoadingMore: false));
    }

    final pageFilter = TransactionFilter(
      startDate: targetPeriod.start,
      endDate: targetPeriod.endExclusive,
      limit: pageSize,
    );
    final summaryResult = await _getLedgerSummary();
    if (seq != _loadSeq) return;
    final pageResult = await _getTransactions(filter: pageFilter);
    if (seq != _loadSeq) return;

    AppError? loadError;
    final items = pageResult.fold(
      (err) {
        loadError = err;
        return null;
      },
      (data) => data,
    );

    if (items == null) {
      final latest = state;
      if (latest is RecordsLoaded && !showSpinner) {
        emit(
          latest.copyWith(
            isRefreshing: false,
            isLoadingMore: false,
            isMutating: false,
            effect: RecordsActionFailed(loadError!),
          ),
        );
      } else {
        emit(RecordsFailure(loadError!));
      }
      return;
    }

    final hasMore = items.length >= pageSize;
    final prevSummary = previous is RecordsLoaded ? previous.summary : null;
    final summary = summaryResult.fold((_) => prevSummary, (s) => s);

    var expense = 0;
    var income = 0;
    if (hasMore) {
      final fullResult = await _getTransactions(
        filter: TransactionFilter(
          startDate: targetPeriod.start,
          endDate: targetPeriod.endExclusive,
        ),
      );
      if (seq != _loadSeq) return;
      final fullItems = fullResult.fold((_) => items, (data) => data);
      (expense, income) = _sumExpenseIncome(fullItems);
    } else {
      (expense, income) = _sumExpenseIncome(items);
    }

    var carryOverMinor = 0;
    final periodStart = targetPeriod.start;
    if (targetCarryOver && periodStart != null) {
      final priorResult = await _getPriorNet(periodStart);
      if (seq != _loadSeq) return;
      carryOverMinor = priorResult.fold((_) => 0, (value) => value);
    }

    emit(
      RecordsLoaded(
        period: targetPeriod,
        loadedPeriod: targetPeriod,
        swapDirection: targetSwapDirection,
        showTotal: targetShowTotal,
        carryOver: targetCarryOver,
        isRefreshing: false,
        isLoadingMore: false,
        isMutating: false,
        summary: summary,
        transactions: items,
        hasMore: hasMore,
        cursor: items.isNotEmpty
            ? TransactionCursor(
                date: items.last.date,
                createdAt: items.last.createdAt,
                localId: items.last.localId,
              )
            : null,
        periodExpenseMinor: expense,
        periodIncomeMinor: income,
        carryOverMinor: carryOverMinor,
        effect: effectAfterLoad,
      ),
    );
  }

  (int expense, int income) _sumExpenseIncome(List<TransactionEntity> items) {
    var expense = 0;
    var income = 0;
    for (final tx in items) {
      final amount = (tx.pcAmountMinor ?? tx.amountMinor).abs();
      if (tx.type == TransactionTypes.withdrawal) {
        expense += amount;
      } else if (tx.type == TransactionTypes.deposit) {
        income += amount;
      }
    }
    return (expense, income);
  }
}
