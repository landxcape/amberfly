import 'package:material_ui/material_ui.dart';

class AppMotion {
  const AppMotion._();

  static const Duration quick = Duration(milliseconds: 120);
  static const Duration standard = Duration(milliseconds: 220);
  static const Duration exit = Duration(milliseconds: 160);
  static const Duration spatial = Duration(milliseconds: 280);
  static const Duration spinnerDelay = Duration(milliseconds: 300);
  static const Duration snackDuration = Duration(seconds: 4);
  static const Duration undoDuration = Duration(seconds: 5);
  static const Duration searchDebounce = Duration(milliseconds: 250);

  static const double pressScale = 0.97;
  static const double identityScale = 1.0;

  static const Curve curve = Curves.easeOutCubic;
  static const Curve enterCurve = Cubic(0.22, 1.0, 0.36, 1.0);
  static const Curve exitCurve = Cubic(0.4, 0.0, 1.0, 1.0);
  static const Curve springCurve = Cubic(0.34, 1.32, 0.64, 1.0);

  /// Returns [Duration.zero] when reduced motion is enabled in platform settings.
  static Duration durationFor(BuildContext context, Duration base) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : base;
  }
}
