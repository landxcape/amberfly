import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/accounts/domain/entities/account_balance_calculator.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:amberfly/features/accounts/domain/usecases/get_account_transactions_usecase.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class AccountDetailsEvent {
  const AccountDetailsEvent();
}

final class AccountDetailsStarted extends AccountDetailsEvent {
  const AccountDetailsStarted({
    required this.accountId,
    this.sortAscending = false,
  });

  final String accountId;
  final bool sortAscending;
}

final class AccountDetailsSortToggled extends AccountDetailsEvent {
  const AccountDetailsSortToggled();
}

final class AccountDetailsLoadMoreRequested extends AccountDetailsEvent {
  const AccountDetailsLoadMoreRequested();
}

final class AccountDetailsBalanceAdjusted extends AccountDetailsEvent {
  const AccountDetailsBalanceAdjusted({
    required this.targetBalanceMinor,
    this.note,
  });

  final int targetBalanceMinor;
  final String? note;
}

final class AccountDetailsEffectCleared extends AccountDetailsEvent {
  const AccountDetailsEffectCleared();
}

sealed class AccountDetailsEffect {
  const AccountDetailsEffect();
}

final class AccountDetailsAdjustmentSaved extends AccountDetailsEffect {
  const AccountDetailsAdjustmentSaved();
}

final class AccountDetailsAdjustmentFailed extends AccountDetailsEffect {
  const AccountDetailsAdjustmentFailed(this.message);

  final String message;
}

sealed class AccountDetailsState {
  const AccountDetailsState();
}

final class AccountDetailsInitial extends AccountDetailsState {
  const AccountDetailsInitial();
}

final class AccountDetailsLoading extends AccountDetailsState {
  const AccountDetailsLoading();
}

final class AccountDetailsLoaded extends AccountDetailsState {
  const AccountDetailsLoaded({
    required this.accountId,
    required this.account,
    required this.records,
    required this.totalCount,
    required this.sortAscending,
    required this.hasMore,
    this.nextCursorDate,
    this.nextCursorLocalId,
    this.isLoadingMore = false,
    this.loadMoreError,
    this.isAdjusting = false,
    this.effect,
  });

  final String accountId;
  final AccountEntity? account;
  final List<AccountTransactionRecord> records;
  final int totalCount;
  final bool sortAscending;
  final bool hasMore;
  final DateTime? nextCursorDate;
  final String? nextCursorLocalId;
  final bool isLoadingMore;
  final String? loadMoreError;
  final bool isAdjusting;
  final AccountDetailsEffect? effect;

  AccountDetailsLoaded copyWith({
    AccountEntity? account,
    List<AccountTransactionRecord>? records,
    int? totalCount,
    bool? sortAscending,
    bool? hasMore,
    DateTime? nextCursorDate,
    String? nextCursorLocalId,
    bool? isLoadingMore,
    String? loadMoreError,
    bool clearLoadMoreError = false,
    bool? isAdjusting,
    AccountDetailsEffect? effect,
    bool clearEffect = false,
  }) {
    return AccountDetailsLoaded(
      accountId: accountId,
      account: account ?? this.account,
      records: records ?? this.records,
      totalCount: totalCount ?? this.totalCount,
      sortAscending: sortAscending ?? this.sortAscending,
      hasMore: hasMore ?? this.hasMore,
      nextCursorDate: nextCursorDate ?? this.nextCursorDate,
      nextCursorLocalId: nextCursorLocalId ?? this.nextCursorLocalId,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreError: clearLoadMoreError ? null : (loadMoreError ?? this.loadMoreError),
      isAdjusting: isAdjusting ?? this.isAdjusting,
      effect: clearEffect ? null : (effect ?? this.effect),
    );
  }
}

final class AccountDetailsError extends AccountDetailsState {
  const AccountDetailsError(this.error);

  final AppError error;
}

class AccountDetailsBloc extends Bloc<AccountDetailsEvent, AccountDetailsState> {
  AccountDetailsBloc(
    this._getAccountTransactions,
    this._transactionsRepository,
  ) : super(const AccountDetailsInitial()) {
    on<AccountDetailsStarted>(_onStarted);
    on<AccountDetailsSortToggled>(_onSortToggled);
    on<AccountDetailsLoadMoreRequested>(_onLoadMoreRequested);
    on<AccountDetailsBalanceAdjusted>(_onBalanceAdjusted);
    on<AccountDetailsEffectCleared>(_onEffectCleared);
  }

  static const int pageSize = 50;

  final GetAccountTransactionsUseCase _getAccountTransactions;
  final TransactionsRepository _transactionsRepository;

  Future<void> _onStarted(
    AccountDetailsStarted event,
    Emitter<AccountDetailsState> emit,
  ) async {
    emit(const AccountDetailsLoading());
    final result = await _getAccountTransactions(
      accountId: event.accountId,
      sortAscending: event.sortAscending,
      limit: pageSize,
    );

    result.fold(
      (error) => emit(AccountDetailsError(error)),
      (page) => emit(
        AccountDetailsLoaded(
          accountId: event.accountId,
          account: page.account,
          records: page.records,
          totalCount: page.totalCount,
          sortAscending: event.sortAscending,
          hasMore: page.hasMore,
          nextCursorDate: page.nextCursorDate,
          nextCursorLocalId: page.nextCursorLocalId,
        ),
      ),
    );
  }

  Future<void> _onSortToggled(
    AccountDetailsSortToggled event,
    Emitter<AccountDetailsState> emit,
  ) async {
    final current = state;
    if (current is! AccountDetailsLoaded) return;

    final nextSortAscending = !current.sortAscending;
    emit(const AccountDetailsLoading());
    final result = await _getAccountTransactions(
      accountId: current.accountId,
      sortAscending: nextSortAscending,
      limit: pageSize,
    );

    result.fold(
      (error) => emit(AccountDetailsError(error)),
      (page) => emit(
        AccountDetailsLoaded(
          accountId: current.accountId,
          account: page.account,
          records: page.records,
          totalCount: page.totalCount,
          sortAscending: nextSortAscending,
          hasMore: page.hasMore,
          nextCursorDate: page.nextCursorDate,
          nextCursorLocalId: page.nextCursorLocalId,
        ),
      ),
    );
  }

  Future<void> _onLoadMoreRequested(
    AccountDetailsLoadMoreRequested event,
    Emitter<AccountDetailsState> emit,
  ) async {
    final current = state;
    if (current is! AccountDetailsLoaded) return;
    if (!current.hasMore || current.isLoadingMore) return;

    emit(current.copyWith(isLoadingMore: true, clearLoadMoreError: true));
    final result = await _getAccountTransactions(
      accountId: current.accountId,
      sortAscending: current.sortAscending,
      limit: pageSize,
      cursorDate: current.nextCursorDate,
      cursorLocalId: current.nextCursorLocalId,
    );

    result.fold(
      (error) => emit(
        current.copyWith(
          isLoadingMore: false,
          loadMoreError: error.displayMessage,
        ),
      ),
      (page) => emit(
        current.copyWith(
          account: page.account ?? current.account,
          records: [...current.records, ...page.records],
          totalCount: page.totalCount,
          hasMore: page.hasMore,
          nextCursorDate: page.nextCursorDate,
          nextCursorLocalId: page.nextCursorLocalId,
          isLoadingMore: false,
          clearLoadMoreError: true,
        ),
      ),
    );
  }

  Future<void> _onBalanceAdjusted(
    AccountDetailsBalanceAdjusted event,
    Emitter<AccountDetailsState> emit,
  ) async {
    final current = state;
    if (current is! AccountDetailsLoaded || current.isAdjusting) return;
    final account = current.account;
    if (account == null) return;

    final draft = AccountBalanceCalculator.buildReconciliationDraft(
      account: account,
      targetBalanceMinor: event.targetBalanceMinor,
      note: event.note,
    );
    if (draft == null) return;

    emit(current.copyWith(isAdjusting: true, clearEffect: true));

    final createResult = await _transactionsRepository.createTransaction(draft);
    if (createResult.isLeft()) {
      final error = createResult.getLeft().toNullable()!;
      emit(
        current.copyWith(
          isAdjusting: false,
          effect: AccountDetailsAdjustmentFailed(error.displayMessage),
        ),
      );
      return;
    }

    final reloadResult = await _getAccountTransactions(
      accountId: current.accountId,
      sortAscending: current.sortAscending,
      limit: pageSize,
    );
    reloadResult.fold(
      (error) => emit(
        current.copyWith(
          isAdjusting: false,
          effect: AccountDetailsAdjustmentFailed(error.displayMessage),
        ),
      ),
      (page) => emit(
        AccountDetailsLoaded(
          accountId: current.accountId,
          account: page.account ?? current.account,
          records: page.records,
          totalCount: page.totalCount,
          sortAscending: current.sortAscending,
          hasMore: page.hasMore,
          nextCursorDate: page.nextCursorDate,
          nextCursorLocalId: page.nextCursorLocalId,
          effect: const AccountDetailsAdjustmentSaved(),
        ),
      ),
    );
  }

  void _onEffectCleared(
    AccountDetailsEffectCleared event,
    Emitter<AccountDetailsState> emit,
  ) {
    final current = state;
    if (current is! AccountDetailsLoaded || current.effect == null) return;
    emit(current.copyWith(clearEffect: true));
  }
}
