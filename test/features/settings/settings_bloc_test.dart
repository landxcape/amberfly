import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_custom_palette_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_hide_balances_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_insecure_http_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_mode_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_preset_usecase.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockGetSettingsUseCase extends Mock implements GetSettingsUseCase {}

class MockUpdateHideBalancesUseCase extends Mock implements UpdateHideBalancesUseCase {}

class MockUpdateThemeModeUseCase extends Mock implements UpdateThemeModeUseCase {}

class MockUpdateThemePresetUseCase extends Mock implements UpdateThemePresetUseCase {}

class MockUpdateCustomPaletteUseCase extends Mock implements UpdateCustomPaletteUseCase {}

class MockUpdateInsecureHttpUseCase extends Mock implements UpdateInsecureHttpUseCase {}

void main() {
  late MockGetSettingsUseCase getSettings;
  late MockUpdateHideBalancesUseCase updateHideBalances;
  late MockUpdateThemeModeUseCase updateThemeMode;
  late MockUpdateThemePresetUseCase updateThemePreset;
  late MockUpdateCustomPaletteUseCase updateCustomPalette;
  late MockUpdateInsecureHttpUseCase updateInsecureHttp;

  const baseSettings = SettingsEntity(
    serverUrl: 'https://firefly.example.com',
    isConfigured: true,
    allowInsecureHttp: false,
    serverVersion: '6.7.8',
    primaryCurrencyCode: 'USD',
    primaryCurrencySymbol: r'$',
    primaryCurrencyDecimals: 2,
    pendingSyncCount: 2,
    failedSyncCount: 1,
    hideBalances: false,
    themeMode: 'system',
    themePreset: 'nordic',
    appVersion: '0.1.0',
  );

  setUp(() {
    getSettings = MockGetSettingsUseCase();
    updateHideBalances = MockUpdateHideBalancesUseCase();
    updateThemeMode = MockUpdateThemeModeUseCase();
    updateThemePreset = MockUpdateThemePresetUseCase();
    updateCustomPalette = MockUpdateCustomPaletteUseCase();
    updateInsecureHttp = MockUpdateInsecureHttpUseCase();
  });

  SettingsBloc buildBloc() => SettingsBloc(
        getSettings,
        updateHideBalances,
        updateThemeMode,
        updateInsecureHttp,
        updateThemePreset,
        updateCustomPalette,
      );

  test('initial state is SettingsInitial', () {
    final bloc = buildBloc();
    expect(bloc.state, const SettingsState.initial());
    bloc.close();
  });

  blocTest<SettingsBloc, SettingsState>(
    'emits [loading, loaded] when SettingsStarted succeeds',
    build: () {
      when(() => getSettings()).thenAnswer((_) async => const Right(baseSettings));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const SettingsEvent.started()),
    expect: () => const <SettingsState>[
      SettingsState.loading(),
      SettingsState.loaded(baseSettings),
    ],
    verify: (_) => verify(() => getSettings()).called(1),
  );

  blocTest<SettingsBloc, SettingsState>(
    'emits [loading, error] when SettingsStarted fails',
    build: () {
      when(() => getSettings()).thenAnswer(
        (_) async => const Left(AppError.storage('Database read failed')),
      );
      return buildBloc();
    },
    act: (bloc) => bloc.add(const SettingsEvent.started()),
    expect: () => const <SettingsState>[
      SettingsState.loading(),
      SettingsState.error('Database read failed'),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'emits updated settings when SettingsRefreshed succeeds',
    build: () {
      when(() => getSettings()).thenAnswer(
        (_) async => Right(baseSettings.copyWith(pendingSyncCount: 0)),
      );
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.refreshed()),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(pendingSyncCount: 0)),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'optimistically updates hideBalances without saving flash or snackbar',
    build: () {
      when(() => updateHideBalances(true)).thenAnswer((_) async => const Right(null));
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.hideBalancesToggled(true)),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(hideBalances: true)),
    ],
    verify: (_) => verify(() => updateHideBalances(true)).called(1),
  );

  blocTest<SettingsBloc, SettingsState>(
    'reverts hideBalances when persistence fails',
    build: () {
      when(() => updateHideBalances(true)).thenAnswer(
        (_) async => const Left(AppError.storage('Disk full')),
      );
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.hideBalancesToggled(true)),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(hideBalances: true)),
      const SettingsState.loaded(baseSettings, errorMessage: 'Disk full'),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'ignores redundant hideBalances toggle',
    build: buildBloc,
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.hideBalancesToggled(false)),
    expect: () => const <SettingsState>[],
    verify: (_) => verifyNever(() => updateHideBalances(any())),
  );

  blocTest<SettingsBloc, SettingsState>(
    'optimistically updates themeMode without saving flash or snackbar',
    build: () {
      when(() => updateThemeMode('dark')).thenAnswer((_) async => const Right(null));
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.themeModeChanged('dark')),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(themeMode: 'dark')),
    ],
    verify: (_) => verify(() => updateThemeMode('dark')).called(1),
  );

  blocTest<SettingsBloc, SettingsState>(
    'reverts themeMode when persistence fails',
    build: () {
      when(() => updateThemeMode('dark')).thenAnswer(
        (_) async => const Left(AppError.storage('Disk full')),
      );
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.themeModeChanged('dark')),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(themeMode: 'dark')),
      const SettingsState.loaded(baseSettings, errorMessage: 'Disk full'),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'ignores redundant themeMode selection',
    build: buildBloc,
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.themeModeChanged('system')),
    expect: () => const <SettingsState>[],
    verify: (_) => verifyNever(() => updateThemeMode(any())),
  );

  blocTest<SettingsBloc, SettingsState>(
    'optimistically updates themePreset without saving flash or snackbar',
    build: () {
      when(() => updateThemePreset('sea_glass')).thenAnswer((_) async => const Right(null));
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.themePresetChanged('sea_glass')),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(themePreset: 'sea_glass')),
    ],
    verify: (_) => verify(() => updateThemePreset('sea_glass')).called(1),
  );

  blocTest<SettingsBloc, SettingsState>(
    'reverts themePreset when persistence fails',
    build: () {
      when(() => updateThemePreset('sea_glass')).thenAnswer(
        (_) async => const Left(AppError.storage('Write failed')),
      );
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.themePresetChanged('sea_glass')),
    expect: () => <SettingsState>[
      SettingsState.loaded(baseSettings.copyWith(themePreset: 'sea_glass')),
      const SettingsState.loaded(baseSettings, errorMessage: 'Write failed'),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'ignores redundant themePreset selection',
    build: buildBloc,
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.themePresetChanged('nordic')),
    expect: () => const <SettingsState>[],
    verify: (_) => verifyNever(() => updateThemePreset(any())),
  );

  blocTest<SettingsBloc, SettingsState>(
    'applies custom palette and switches themePreset to custom',
    build: () {
      when(() => updateCustomPalette(any())).thenAnswer((_) async => const Right(null));
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(
      const SettingsEvent.customPaletteApplied(
        '{"hue":180,"saturation":0.5,"is_duo":false,"secondary_hue":30,"secondary_saturation":0.45}',
      ),
    ),
    expect: () => <SettingsState>[
      const SettingsState.loaded(baseSettings, isSaving: true),
      SettingsState.loaded(
        baseSettings.copyWith(
          themePreset: 'custom',
          customPaletteJson:
              '{"hue":180,"saturation":0.5,"is_duo":false,"secondary_hue":30,"secondary_saturation":0.45}',
        ),
        feedbackKey: 'settings.saved',
      ),
    ],
    verify: (_) => verify(() => updateCustomPalette(any())).called(1),
  );

  blocTest<SettingsBloc, SettingsState>(
    'updates allowInsecureHttp on SettingsInsecureHttpToggled success',
    build: () {
      when(() => updateInsecureHttp(true)).thenAnswer((_) async => const Right(null));
      return buildBloc();
    },
    seed: () => const SettingsState.loaded(baseSettings),
    act: (bloc) => bloc.add(const SettingsEvent.insecureHttpToggled(true)),
    expect: () => <SettingsState>[
      const SettingsState.loaded(baseSettings, isSaving: true),
      SettingsState.loaded(
        baseSettings.copyWith(allowInsecureHttp: true),
        feedbackKey: 'settings.saved',
      ),
    ],
    verify: (_) => verify(() => updateInsecureHttp(true)).called(1),
  );
}
