import 'dart:async';
import 'dart:ui' as ui;

import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/router/app_router.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:amberfly/shared/widgets/sync_refresh_scope.dart';
import 'package:drift/drift.dart' show Value;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refract_glass/refract_glass.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const Duration _resumeSyncThrottle = Duration(seconds: 60);
  static const EventChannel _shakeChannel =
      EventChannel('np.com.shakyapurna.amberfly/shake');
  static const MethodChannel _hapticsChannel =
      MethodChannel('np.com.shakyapurna.amberfly/haptics');

  final GlobalKey _captureKey = GlobalKey();
  late final AppDatabase _db;
  late final SyncBloc _syncBloc;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeOutAnimation;
  final ValueNotifier<bool> _hideBalances = ValueNotifier<bool>(false);
  final ValueNotifier<String?> _lastSyncedAt = ValueNotifier<String?>(null);

  StreamSubscription<ThemeMode>? _themeSub;
  StreamSubscription<String>? _presetSub;
  StreamSubscription<CustomPaletteSpec?>? _customPaletteSub;
  StreamSubscription<bool>? _hideBalancesSub;
  StreamSubscription<String?>? _lastSyncedAtSub;
  StreamSubscription<dynamic>? _shakeSub;

  ThemeMode _themeMode = ThemeMode.dark;
  String _presetId = AppColors.defaultPresetId;
  CustomPaletteSpec? _customSpec;
  ThemeMode _pendingThemeMode = ThemeMode.dark;
  String _pendingPresetId = AppColors.defaultPresetId;
  CustomPaletteSpec? _pendingCustomSpec;
  bool _themeLoaded = false;
  bool _presetLoaded = false;
  bool _paletteLoaded = false;
  bool _captureDeferred = false;
  ui.Image? _transitionSnapshot;
  DateTime? _lastAutoSyncAt;

  bool get _hasLoadedTheme =>
      _themeLoaded && _presetLoaded && _paletteLoaded;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _fadeController = AnimationController(
      vsync: this,
      duration: AppMotion.standard,
    )..addStatusListener(_onFadeStatus);
    _fadeOutAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeController, curve: AppMotion.curve),
    );

    _db = sl<AppDatabase>();
    _syncBloc = sl<SyncBloc>()..add(const SyncEvent.loadRequested());
    _themeSub = (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(StorageKeys.themeMode)))
        .watchSingleOrNull()
        .map((row) => _parseThemeMode(row?.value))
        .distinct()
        .listen((mode) {
      final wasLoaded = _hasLoadedTheme;
      _themeLoaded = true;
      _pendingThemeMode = mode;
      if (!wasLoaded) {
        if (mounted && _themeMode != mode) {
          setState(() => _themeMode = mode);
        }
        return;
      }
      _scheduleThemeCommit();
    });
    _presetSub = (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(StorageKeys.themePreset)))
        .watchSingleOrNull()
        .map((row) {
          final raw =
              row?.value.trim().toLowerCase() ?? AppColors.defaultPresetId;
          if (raw == AppColors.customPresetId ||
              AppColors.presetIds.contains(raw)) {
            return raw;
          }
          return AppColors.defaultPresetId;
        })
        .distinct()
        .listen((preset) {
      final wasLoaded = _hasLoadedTheme;
      _presetLoaded = true;
      _pendingPresetId = preset;
      if (!wasLoaded) {
        if (mounted && _presetId != preset) {
          setState(() => _presetId = preset);
        }
        return;
      }
      _scheduleThemeCommit();
    });
    _customPaletteSub = (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(StorageKeys.customPaletteJson)))
        .watchSingleOrNull()
        .map((row) => CustomPaletteSpec.tryDecode(row?.value))
        .distinct()
        .listen((spec) {
      final wasLoaded = _hasLoadedTheme;
      _paletteLoaded = true;
      _pendingCustomSpec = spec;
      if (!wasLoaded) {
        if (mounted && _customSpec != spec) {
          setState(() => _customSpec = spec);
        }
        return;
      }
      _scheduleThemeCommit();
    });
    _hideBalancesSub = (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(StorageKeys.hideBalances)))
        .watchSingleOrNull()
        .map((row) => row?.value.toLowerCase() == 'true')
        .distinct()
        .listen((hidden) => _hideBalances.value = hidden);
    _lastSyncedAtSub = (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(StorageKeys.lastSyncedAt)))
        .watchSingleOrNull()
        .map((row) => row?.value)
        .distinct()
        .listen((value) => _lastSyncedAt.value = value);
    _shakeSub = _shakeChannel.receiveBroadcastStream().listen(
      (_) async {
        await _setHideBalances(!_hideBalances.value);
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
    _triggerOnDemandSync(force: true);
  }

  void _onFadeStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && _transitionSnapshot != null) {
      final old = _transitionSnapshot;
      _transitionSnapshot = null;
      if (mounted) {
        setState(() {});
      }
      old?.dispose();
    }
  }

  void _scheduleThemeCommit() {
    if (!mounted) return;
    if (_pendingThemeMode == _themeMode &&
        _pendingPresetId == _presetId &&
        _pendingCustomSpec == _customSpec) {
      return;
    }

    final disableAnimations = WidgetsBinding
        .instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    if (disableAnimations) {
      _clearSnapshot();
      setState(() {
        _themeMode = _pendingThemeMode;
        _presetId = _pendingPresetId;
        _customSpec = _pendingCustomSpec;
      });
      return;
    }

    final ro = _captureKey.currentContext?.findRenderObject();
    if (ro is RenderRepaintBoundary &&
        ro.hasSize &&
        ro.size.width > 0 &&
        ro.size.height > 0) {
      var canCapture = true;
      assert(() {
        canCapture = !ro.debugNeedsPaint;
        return true;
      }());
      if (!canCapture) {
        if (!_captureDeferred) {
          _captureDeferred = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _captureDeferred = false;
            _scheduleThemeCommit();
          });
        }
        return;
      }
      try {
        final dpr = View.of(context).devicePixelRatio;
        final snapshot = ro.toImageSync(pixelRatio: dpr);
        _transitionSnapshot?.dispose();
        _transitionSnapshot = snapshot;
      } catch (_) {
        _clearSnapshot();
      }
    }

    setState(() {
      _themeMode = _pendingThemeMode;
      _presetId = _pendingPresetId;
      _customSpec = _pendingCustomSpec;
    });
    if (_transitionSnapshot != null) {
      _fadeController.forward(from: 0.0);
    }
  }

  void _clearSnapshot() {
    _transitionSnapshot?.dispose();
    _transitionSnapshot = null;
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
    _lastSyncedAtSub?.cancel();
    _themeSub?.cancel();
    _presetSub?.cancel();
    _customPaletteSub?.cancel();
    _hideBalances.dispose();
    _lastSyncedAt.dispose();
    _fadeController
      ..removeStatusListener(_onFadeStatus)
      ..dispose();
    _clearSnapshot();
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
    final presetId =
        _presetId == AppColors.customPresetId && _customSpec == null
            ? AppColors.defaultPresetId
            : _presetId;

    return BlocProvider<SyncBloc>.value(
      value: _syncBloc,
      child: MaterialApp.router(
        title: AppConstants.appName,
        theme: AppTheme.lightFor(
          presetId,
          customPalette: _customSpec,
        ),
        darkTheme: AppTheme.darkFor(
          presetId,
          customPalette: _customSpec,
        ),
        themeMode: _themeMode,
        themeAnimationDuration: Duration.zero,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        builder: (context, child) {
          final brightness = Theme.of(context).brightness;
          final isDark = brightness == Brightness.dark;
          final palette = AmberflyThemeExtension.of(context);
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
          final overlayStyle = SystemUiOverlayStyle(
            statusBarColor: AppColors.transparent,
            systemNavigationBarColor: AppColors.transparent,
            statusBarIconBrightness:
                isDark ? Brightness.light : Brightness.dark,
            statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
            systemNavigationBarIconBrightness:
                isDark ? Brightness.light : Brightness.dark,
          );
          final snapshot = _transitionSnapshot;

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: overlayStyle,
            child: RefractGlassScope(
              brightness: brightness,
              data: RefractGlassTheme(
                hero: RefractGlassStyle.fromBrightness(brightness).copyWith(
                  tintColor: isDark ? palette.raisedSurface : palette.bg,
                  specularColor: specular,
                  grainStrength: isDark ? null : 0.046,
                  shadows: isDark ? null : lightShadows,
                ),
                chrome: RefractGlassStyle.narrowBar(brightness).copyWith(
                  tintColor: isDark ? palette.raisedSurface : palette.bg,
                  specularColor: specular,
                  baseOpacity: isDark ? null : 0.58,
                  grainStrength: isDark ? null : 0.044,
                  shadows: const [],
                ),
                sheet: RefractGlassStyle.sheet(brightness).copyWith(
                  tintColor: palette.surface,
                  specularColor: specular,
                  grainStrength: isDark ? null : 0.040,
                  shadows: isDark ? null : lightShadows,
                ),
              ),
              child: ValueListenableBuilder<String?>(
                valueListenable: _lastSyncedAt,
                builder: (context, syncedAt, scopedChild) => SyncRefreshScope(
                  lastSyncedAt: syncedAt,
                  requestSync: () => _triggerOnDemandSync(force: true),
                  child: scopedChild!,
                ),
                child: ValueListenableBuilder<bool>(
                  valueListenable: _hideBalances,
                  builder: (context, hidden, scopedChild) =>
                      PrivacyPreferencesScope(
                    hideBalances: hidden,
                    onChanged: _setHideBalances,
                    child: scopedChild!,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      RepaintBoundary(
                        key: _captureKey,
                        child: child ?? const SizedBox.shrink(),
                      ),
                      if (snapshot != null)
                        IgnorePointer(
                          child: FadeTransition(
                            opacity: _fadeOutAnimation,
                            child: RawImage(
                              image: snapshot,
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.low,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
