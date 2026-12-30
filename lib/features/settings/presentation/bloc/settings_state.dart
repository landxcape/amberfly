part of 'settings_bloc.dart';

@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState.initial() = SettingsInitial;
  const factory SettingsState.loading() = SettingsLoading;
  const factory SettingsState.loaded(
    SettingsEntity settings, {
    @Default(false) bool isSaving,
    @Default(false) bool isCheckingUpdate,
    AppUpdateInfo? updateInfo,
    @Default(0) int updateCheckSeq,
    String? feedbackKey,
    String? errorMessage,
  }) = SettingsLoaded;
  const factory SettingsState.error(String message) = SettingsError;
}
