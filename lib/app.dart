import 'dart:async';

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/router/app_router.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:amberfly/shared/widgets/sync_refresh_scope.dart';
import 'package:drift/drift.dart' show Value;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refract_glass/refract_glass.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  static const Duration _resumeSyncThrottle = Duration(seconds: 60);
  static const EventChannel _shakeChannel =
      EventChannel('np.com.shakyapurna.amberfly/shake');
  static const MethodChannel _hapticsChannel =
      MethodChannel('np.com.shakyapurna.amberfly/haptics');

  late final AppDatabase _db;
  late final SyncBloc _syncBloc;
  late final Stream<ThemeMode> _themeStream;
  late final Stream<String> _themePresetStream;
  late final Stream<CustomPaletteSpec?> _customPaletteStream;
  late final Stream<bool> _hideBalancesStream;
  late final Stream<String?> _lastSyncedAtStream;
  StreamSubscription<bool>? _hideBalancesSub;
  StreamSubscription<dynamic>? _shakeSub;
  bool _hideBalances = false;
  DateTime? _lastAutoSyncAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _db = sl<AppDatabase>();
    _syncBloc = sl<SyncBloc>()..add(const SyncEvent.loadRequested());
    _themeStream = (_db.select(_db.appSettings)..where((t) => t.key.equals(StorageKeys.themeMode)))
        .watchSingleOrNull()
        .map((row) => _parseThemeMode(row?.value));
    _themePresetStream =
        (_db.select(_db.appSettings)..where((t) => t.key.equals(StorageKeys.themePreset)))
            .watchSingleOrNull()
            .map((row) {
              final raw = row?.value.trim().toLowerCase() ??
                  AppColors.defaultPresetId;
              if (raw == AppColors.customPresetId ||
                  AppColors.presetIds.contains(raw)) {
                return raw;
              }
              return AppColors.defaultPresetId;
            });
    _customPaletteStream =
        (_db.select(_db.appSettings)..where((t) => t.key.equals(StorageKeys.customPaletteJson)))
            .watchSingleOrNull()
            .map((row) => CustomPaletteSpec.tryDecode(row?.value));
    _hideBalancesStream =
        (_db.select(_db.appSettings)..where((t) => t.key.equals(StorageKeys.hideBalances)))
            .watchSingleOrNull()
            .map((row) => row?.value.toLowerCase() == 'true')
            .asBroadcastStream();
    _hideBalancesSub = _hideBalancesStream.listen((hidden) {
      _hideBalances = hidden;
    });
    _shakeSub = _shakeChannel.receiveBroadcastStream().listen(
      (_) async {
        await _setHideBalances(!_hideBalances);
        try {
          await _hapticsChannel.invokeMethod<void>('tick');
        } on MissingPluginException {
          // Ignore unsupported platforms / tests without native haptics channel.
        }
      },
      onError: (_) {
        // Ignore unsupported platforms / missing sensor channels cleanly.
      },
    );
    _lastSyncedAtStream =
        (_db.select(_db.appSettings)..where((t) => t.key.equals(StorageKeys.lastSyncedAt)))
            .watchSingleOrNull()
            .map((row) => row?.value);
    _triggerOnDemandSync(force: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _triggerOnDemandSync();
    }
  }

  void _triggerOnDemandSync({bool force = false}) {
    final now = DateTime.now();
    if (!force &&
        _lastAutoSyncAt != null &&
        now.difference(_lastAutoSyncAt!) < _resumeSyncThrottle) {
      return;
    }
    _lastAutoSyncAt = now;
    _syncBloc.add(const SyncEvent.syncRequested());
  }

  @override
  void dispose() {
    _shakeSub?.cancel();
    _hideBalancesSub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _syncBloc.close();
    super.dispose();
  }

  /// Warm Charcoal Dark is the default when no explicit theme preference is saved.
  ThemeMode _parseThemeMode(String? raw) => switch (raw) {
        'light' => ThemeMode.light,
        'system' => ThemeMode.system,
        _ => ThemeMode.dark,
      };

  Future<void> _setHideBalances(bool value) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: const Value(StorageKeys.hideBalances),
            value: Value(value ? 'true' : 'false'),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SyncBloc>.value(
      value: _syncBloc,
      child: StreamBuilder<String?>(
        stream: _lastSyncedAtStream,
        builder: (context, syncSnapshot) {
          return SyncRefreshScope(
            lastSyncedAt: syncSnapshot.data,
            requestSync: () => _triggerOnDemandSync(force: true),
            child: StreamBuilder<bool>(
              stream: _hideBalancesStream,
              initialData: false,
              builder: (context, hideSnapshot) {
                return PrivacyPreferencesScope(
                  hideBalances: hideSnapshot.data ?? false,
                  onChanged: _setHideBalances,
                  child: StreamBuilder<ThemeMode>(
                    stream: _themeStream,
                    initialData: ThemeMode.dark,
                    builder: (context, snapshot) {
                      return StreamBuilder<String>(
                        stream: _themePresetStream,
                        initialData: AppColors.defaultPresetId,
                        builder: (context, presetSnapshot) {
                          return StreamBuilder<CustomPaletteSpec?>(
                            stream: _customPaletteStream,
                            builder: (context, customSnapshot) {
                              final customSpec = customSnapshot.data;
                              final rawPreset = presetSnapshot.data ??
                                  AppColors.defaultPresetId;
                              final presetId =
                                  rawPreset == AppColors.customPresetId &&
                                          customSpec == null
                                      ? AppColors.defaultPresetId
                                      : rawPreset;
                              return MaterialApp.router(
                                title: AppConstants.appName,
                                theme: AppTheme.lightFor(
                                  presetId,
                                  customPalette: customSpec,
                                ),
                                darkTheme: AppTheme.darkFor(
                                  presetId,
                                  customPalette: customSpec,
                                ),
                                themeMode: snapshot.data ?? ThemeMode.dark,
                                routerConfig: AppRouter.router,
                                debugShowCheckedModeBanner: false,
                                localizationsDelegates:
                                    context.localizationDelegates,
                                supportedLocales: context.supportedLocales,
                                locale: context.locale,
                                builder: (context, child) {
                                  final brightness =
                                      Theme.of(context).brightness;
                                  final isDark = brightness == Brightness.dark;
                                  final palette =
                                      AmberflyThemeExtension.of(context);
                                  final specular = isDark
                                      ? AppColors.textPrimaryDark
                                      : AppColors.glassSpecularLight;
                                  const lightShadows = [
                                    BoxShadow(
                                      color: AppColors.glassShadowLight,
                                      blurRadius: 24,
                                      offset: Offset(0, 10),
                                    ),
                                  ];
                                  return RefractGlassScope(
                                    brightness: brightness,
                                    data: RefractGlassTheme(
                                      hero: RefractGlassStyle.fromBrightness(
                                        brightness,
                                      ).copyWith(
                                        tintColor: isDark
                                            ? palette.raisedSurface
                                            : palette.bg,
                                        specularColor: specular,
                                        grainStrength: isDark ? null : 0.046,
                                        shadows: isDark ? null : lightShadows,
                                      ),
                                      chrome: RefractGlassStyle.narrowBar(
                                        brightness,
                                      ).copyWith(
                                        tintColor: isDark
                                            ? palette.raisedSurface
                                            : palette.bg,
                                        specularColor: specular,
                                        baseOpacity: isDark ? null : 0.58,
                                        grainStrength: isDark ? null : 0.044,
                                        shadows: const [],
                                      ),
                                      sheet: RefractGlassStyle.sheet(
                                        brightness,
                                      ).copyWith(
                                        tintColor: palette.surface,
                                        specularColor: specular,
                                        grainStrength: isDark ? null : 0.040,
                                        shadows: isDark ? null : lightShadows,
                                      ),
                                    ),
                                    child: child ?? const SizedBox.shrink(),
                                  );
                                },
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
