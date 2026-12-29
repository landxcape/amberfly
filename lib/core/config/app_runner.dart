import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/localization/app_locales.dart';

typedef RunnerResult = ({Widget app});

class AppRunner {
  /// Initializes core services and returns the configured root widget.
  static Future<RunnerResult> init({
    required Widget app,
    Widget Function(Widget)? stateWrapper,
  }) async {
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    await configureDependencies();

    final stateApp = stateWrapper?.call(app) ?? app;

    final localizedApp = EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.path,
      fallbackLocale: AppLocales.en.locale,
      child: stateApp,
    );

    return (app: localizedApp);
  }
}
