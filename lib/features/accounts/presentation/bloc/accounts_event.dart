import 'package:amberfly/features/accounts/presentation/bloc/accounts_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'accounts_event.freezed.dart';

@freezed
sealed class AccountsEvent with _$AccountsEvent {
  const factory AccountsEvent.started() = AccountsStarted;
  const factory AccountsEvent.localReloaded() = AccountsLocalReloaded;
  const factory AccountsEvent.refreshed() = AccountsRefreshed;
  const factory AccountsEvent.filterChanged(AccountFilter filter) = AccountsFilterChanged;
}
