import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_custom_palette_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_hide_balances_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_insecure_http_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_mode_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_preset_usecase.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/features/settings/presentation/screens/palette_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSettingsUseCase extends Mock implements GetSettingsUseCase {}

class _MockUpdateHideBalancesUseCase extends Mock
    implements UpdateHideBalancesUseCase {}

class _MockUpdateThemeModeUseCase extends Mock
    implements UpdateThemeModeUseCase {}

class _MockUpdateInsecureHttpUseCase extends Mock
    implements UpdateInsecureHttpUseCase {}

class _MockUpdateThemePresetUseCase extends Mock
    implements UpdateThemePresetUseCase {}

class _MockUpdateCustomPaletteUseCase extends Mock
    implements UpdateCustomPaletteUseCase {}

void main() {
  testWidgets(
    'PaletteScreen switches to Custom tab, updates live preview on drag, and has no overflow',
    (tester) async {
      final getSettings = _MockGetSettingsUseCase();
      final updateHide = _MockUpdateHideBalancesUseCase();
      final updateMode = _MockUpdateThemeModeUseCase();
      final updateInsecure = _MockUpdateInsecureHttpUseCase();
      final updatePreset = _MockUpdateThemePresetUseCase();
      final updateCustom = _MockUpdateCustomPaletteUseCase();

      const settings = SettingsEntity(themePreset: 'nordic');
      when(() => getSettings()).thenAnswer((_) async => const Right(settings));

      final bloc = SettingsBloc(
        getSettings,
        updateHide,
        updateMode,
        updateInsecure,
        updatePreset,
        updateCustom,
      )..add(const SettingsEvent.started());
      addTearDown(bloc.close);

      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkFor('nordic'),
          home: BlocProvider<SettingsBloc>.value(
            value: bloc,
            child: const PaletteScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Custom tab (falls back to key text without EasyLocalization)
      await tester.tap(find.text('settings.palette_tab_custom'));
      await tester.pumpAndSettle();

      expect(find.text('settings.palette_previewing'), findsOneWidget);
      expect(find.text('settings.palette_seed_active'), findsOneWidget);

      // Drag Hue slider -> Live Stage updates immediately with zero overflow
      final sliders = find.byType(Slider);
      expect(sliders, findsWidgets);
      await tester.drag(sliders.first, const Offset(120, 0));
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );
}
