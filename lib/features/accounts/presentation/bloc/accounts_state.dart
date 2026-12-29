import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'accounts_state.freezed.dart';

enum AccountFilter {
  myAccounts,
  assets,
  liabilities,
  expenses,
  revenue,
  all;

  bool matches(AccountEntity account) {
    return switch (this) {
      AccountFilter.myAccounts =>
        account.type == FireflyAccountTypes.asset ||
            account.type == FireflyAccountTypes.cash ||
            account.type == FireflyAccountTypes.liability ||
            account.type == FireflyAccountTypes.liabilities,
      AccountFilter.all => true,
      AccountFilter.assets =>
        account.type == FireflyAccountTypes.asset || account.type == FireflyAccountTypes.cash,
      AccountFilter.liabilities =>
        account.type == FireflyAccountTypes.liability || account.type == FireflyAccountTypes.liabilities,
      AccountFilter.expenses => account.type == FireflyAccountTypes.expense,
      AccountFilter.revenue => account.type == FireflyAccountTypes.revenue,
    };
  }
}

@freezed
sealed class AccountsState with _$AccountsState {
  const factory AccountsState.initial() = AccountsInitial;
  const factory AccountsState.loading() = AccountsLoading;
  const factory AccountsState.loaded({
    required AccountsSummaryEntity summary,
    @Default(AccountFilter.myAccounts) AccountFilter filter,
    @Default(false) bool isRefreshing,
    @Default(false) bool isOffline,
    String? errorMessage,
  }) = AccountsLoaded;
  const factory AccountsState.error(AppError error) = AccountsError;
}
