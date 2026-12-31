import 'package:material_ui/material_ui.dart';
import 'package:amberfly/core/config/app_runner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amberfly/core/utils/logger.dart';
import 'package:refract_glass/refract_glass.dart';

import 'package:amberfly/app.dart';

void main() async {
  final (:app) = await AppRunner.init(
    app: const MyApp(),
    stateWrapper: (child) {
      Bloc.observer = AppBlocObserver();
      return child;
    },
  );
  await Future.wait<void>([
    RefractGlass.preload(),
    GrainSurface.preload(),
  ]);

  runApp(app);
}

class AppBlocObserver extends BlocObserver {
  @override
  void onChange(
    BlocBase<Object?> bloc,
    Change<Object?> change,
  ) {
    super.onChange(bloc, change);
    logger.info('BLOC: ${bloc.runtimeType} -> $change');
  }
}

