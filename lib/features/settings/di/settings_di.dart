import 'package:amberfly/features/settings/data/data_sources/local_data_sources/settings_local_data_source.dart';
import 'package:amberfly/features/settings/data/data_sources/remote_data_sources/app_update_remote_data_source.dart';
import 'package:amberfly/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:amberfly/features/settings/domain/repositories/settings_repository.dart';
import 'package:amberfly/features/settings/domain/usecases/check_for_update_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/open_external_url_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_hide_balances_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_insecure_http_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_custom_palette_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_mode_usecase.dart';
import 'package:amberfly/features/settings/domain/usecases/update_theme_preset_usecase.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:get_it/get_it.dart';

class SettingsDI {
  static void init(GetIt sl) {
    sl.registerLazySingleton<SettingsLocalDataSource>(
      () => SettingsLocalDataSourceImpl(
        sl(),
        sl(),
      ),
    );

    sl.registerLazySingleton<AppUpdateRemoteDataSource>(
      () => AppUpdateRemoteDataSourceImpl(),
    );

    sl.registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(sl(), sl()),
    );

    sl.registerLazySingleton<GetSettingsUseCase>(
      () => GetSettingsUseCase(sl()),
    );
    sl.registerLazySingleton<CheckForUpdateUseCase>(
      () => CheckForUpdateUseCase(sl()),
    );
    sl.registerLazySingleton<OpenExternalUrlUseCase>(
      () => OpenExternalUrlUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateHideBalancesUseCase>(
      () => UpdateHideBalancesUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateThemeModeUseCase>(
      () => UpdateThemeModeUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateThemePresetUseCase>(
      () => UpdateThemePresetUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateCustomPaletteUseCase>(
      () => UpdateCustomPaletteUseCase(sl()),
    );
    sl.registerLazySingleton<UpdateInsecureHttpUseCase>(
      () => UpdateInsecureHttpUseCase(sl()),
    );

    sl.registerFactory<SettingsBloc>(
      () => SettingsBloc(
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
      ),
    );
  }
}
