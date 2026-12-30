part of 'settings_bloc.dart';

@freezed
sealed class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.started() = SettingsStarted;
  const factory SettingsEvent.refreshed() = SettingsRefreshed;
  const factory SettingsEvent.hideBalancesToggled(bool hide) = SettingsHideBalancesToggled;
  const factory SettingsEvent.themeModeChanged(String mode) = SettingsThemeModeChanged;
  const factory SettingsEvent.themePresetChanged(String presetId) = SettingsThemePresetChanged;
  const factory SettingsEvent.customPaletteApplied(String json) = SettingsCustomPaletteApplied;
  const factory SettingsEvent.insecureHttpToggled(bool allow) = SettingsInsecureHttpToggled;
  const factory SettingsEvent.checkForUpdateRequested() = SettingsCheckForUpdateRequested;
  const factory SettingsEvent.openExternalUrlRequested(String url) =
      SettingsOpenExternalUrlRequested;
}
