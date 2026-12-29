import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_custom_palette_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_hide_balances_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_insecure_http_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_mode_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_preset_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_event.dart';
part 'settings_state.dart';
part 'settings_bloc.freezed.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc(
    this._getSettingsUseCase,
    this._updateHideBalancesUseCase,
    this._updateThemeModeUseCase,
    this._updateInsecureHttpUseCase,
    this._updateThemePresetUseCase,
    this._updateCustomPaletteUseCase,
  ) : super(const SettingsInitial()) {
    on<SettingsStarted>(_onStarted);
    on<SettingsRefreshed>(_onRefreshed);
    on<SettingsHideBalancesToggled>(_onHideBalancesToggled);
    on<SettingsThemeModeChanged>(_onThemeModeChanged);
    on<SettingsThemePresetChanged>(_onThemePresetChanged);
    on<SettingsCustomPaletteApplied>(_onCustomPaletteApplied);
    on<SettingsInsecureHttpToggled>(_onInsecureHttpToggled);
  }

  final GetSettingsUseCase _getSettingsUseCase;
  final UpdateHideBalancesUseCase _updateHideBalancesUseCase;
  final UpdateThemeModeUseCase _updateThemeModeUseCase;
  final UpdateInsecureHttpUseCase _updateInsecureHttpUseCase;
  final UpdateThemePresetUseCase _updateThemePresetUseCase;
  final UpdateCustomPaletteUseCase _updateCustomPaletteUseCase;

  Future<void> _onStarted(
    SettingsStarted event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsState.loading());
    await _loadSettings(emit);
  }

  Future<void> _onRefreshed(
    SettingsRefreshed event,
    Emitter<SettingsState> emit,
  ) async {
    await _loadSettings(emit);
  }

  Future<void> _loadSettings(Emitter<SettingsState> emit) async {
    final result = await _getSettingsUseCase();
    result.fold(
      (error) => emit(SettingsState.error(error.displayMessage)),
      (settings) => emit(SettingsState.loaded(settings)),
    );
  }

  Future<void> _onHideBalancesToggled(
    SettingsHideBalancesToggled event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsLoaded) return;

    emit(current.copyWith(isSaving: true, feedbackKey: null, errorMessage: null));
    final result = await _updateHideBalancesUseCase(event.hide);
    result.fold(
      (error) => emit(
        current.copyWith(
          isSaving: false,
          errorMessage: error.displayMessage,
        ),
      ),
      (_) => emit(
        current.copyWith(
          settings: current.settings.copyWith(hideBalances: event.hide),
          isSaving: false,
          feedbackKey: 'settings.saved',
        ),
      ),
    );
  }

  Future<void> _onThemeModeChanged(
    SettingsThemeModeChanged event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsLoaded) return;

    emit(current.copyWith(isSaving: true, feedbackKey: null, errorMessage: null));
    final result = await _updateThemeModeUseCase(event.mode);
    result.fold(
      (error) => emit(
        current.copyWith(
          isSaving: false,
          errorMessage: error.displayMessage,
        ),
      ),
      (_) => emit(
        current.copyWith(
          settings: current.settings.copyWith(themeMode: event.mode),
          isSaving: false,
          feedbackKey: 'settings.saved',
        ),
      ),
    );
  }

  Future<void> _onThemePresetChanged(
    SettingsThemePresetChanged event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsLoaded) return;

    emit(current.copyWith(isSaving: true, feedbackKey: null, errorMessage: null));
    final result = await _updateThemePresetUseCase(event.presetId);
    result.fold(
      (error) => emit(
        current.copyWith(
          isSaving: false,
          errorMessage: error.displayMessage,
        ),
      ),
      (_) => emit(
        current.copyWith(
          settings: current.settings.copyWith(themePreset: event.presetId),
          isSaving: false,
          feedbackKey: 'settings.saved',
        ),
      ),
    );
  }

  Future<void> _onCustomPaletteApplied(
    SettingsCustomPaletteApplied event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsLoaded) return;

    emit(current.copyWith(isSaving: true, feedbackKey: null, errorMessage: null));
    final result = await _updateCustomPaletteUseCase(event.json);
    result.fold(
      (error) => emit(
        current.copyWith(
          isSaving: false,
          errorMessage: error.displayMessage,
        ),
      ),
      (_) => emit(
        current.copyWith(
          settings: current.settings.copyWith(
            themePreset: AppColors.customPresetId,
            customPaletteJson: event.json,
          ),
          isSaving: false,
          feedbackKey: 'settings.saved',
        ),
      ),
    );
  }

  Future<void> _onInsecureHttpToggled(
    SettingsInsecureHttpToggled event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsLoaded) return;

    emit(current.copyWith(isSaving: true, feedbackKey: null, errorMessage: null));
    final result = await _updateInsecureHttpUseCase(event.allow);
    result.fold(
      (error) => emit(
        current.copyWith(
          isSaving: false,
          errorMessage: error.displayMessage,
        ),
      ),
      (_) => emit(
        current.copyWith(
          settings: current.settings.copyWith(allowInsecureHttp: event.allow),
          isSaving: false,
          feedbackKey: 'settings.saved',
        ),
      ),
    );
  }
}
