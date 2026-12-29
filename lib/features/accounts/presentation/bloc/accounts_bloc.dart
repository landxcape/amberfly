import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/accounts/domain/usecases/get_accounts_usecase.dart';
import 'package:amberfly/features/accounts/domain/usecases/refresh_accounts_usecase.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_event.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountsBloc extends Bloc<AccountsEvent, AccountsState> {
  AccountsBloc(
    this._getAccounts,
    this._refreshAccounts,
  ) : super(const AccountsState.initial()) {
    on<AccountsStarted>(_onStarted);
    on<AccountsLocalReloaded>(_onLocalReloaded);
    on<AccountsRefreshed>(_onRefreshed);
    on<AccountsFilterChanged>(_onFilterChanged);
  }

  final GetAccountsUseCase _getAccounts;
  final RefreshAccountsUseCase _refreshAccounts;

  Future<void> _onStarted(
    AccountsStarted event,
    Emitter<AccountsState> emit,
  ) async {
    emit(const AccountsState.loading());
    final localResult = await _getAccounts();

    localResult.fold(
      (error) => emit(AccountsState.error(error)),
      (summary) => emit(AccountsState.loaded(summary: summary)),
    );
  }

  Future<void> _onLocalReloaded(
    AccountsLocalReloaded event,
    Emitter<AccountsState> emit,
  ) async {
    final current = state;
    final localResult = await _getAccounts();

    localResult.fold(
      (error) {
        if (current is AccountsLoaded) {
          emit(current.copyWith(errorMessage: error.displayMessage));
        } else {
          emit(AccountsState.error(error));
        }
      },
      (summary) {
        if (current is AccountsLoaded) {
          emit(current.copyWith(summary: summary));
        } else {
          emit(AccountsState.loaded(summary: summary));
        }
      },
    );
  }

  Future<void> _onRefreshed(
    AccountsRefreshed event,
    Emitter<AccountsState> emit,
  ) async {
    final current = state;
    if (current is AccountsLoaded) {
      emit(
        current.copyWith(
          isRefreshing: true,
          errorMessage: null,
        ),
      );
    } else {
      emit(const AccountsState.loading());
    }

    final result = await _refreshAccounts();
    result.fold(
      (error) {
        if (current is AccountsLoaded) {
          emit(
            current.copyWith(
              isRefreshing: false,
              isOffline: error.isOfflineOrTransient,
              errorMessage: error.isOfflineOrTransient ? null : error.displayMessage,
            ),
          );
        } else {
          emit(AccountsState.error(error));
        }
      },
      (summary) {
        final filter = current is AccountsLoaded ? current.filter : AccountFilter.all;
        emit(
          AccountsState.loaded(
            summary: summary,
            filter: filter,
            isRefreshing: false,
            isOffline: false,
            errorMessage: null,
          ),
        );
      },
    );
  }

  void _onFilterChanged(
    AccountsFilterChanged event,
    Emitter<AccountsState> emit,
  ) {
    final current = state;
    if (current is AccountsLoaded) {
      emit(current.copyWith(filter: event.filter));
    }
  }
}
