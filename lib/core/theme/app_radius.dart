import 'package:material_ui/material_ui.dart';

class AppRadius {
  const AppRadius._();

  static const double r8 = 8.0;
  static const double r12 = 12.0;
  static const double r16 = 16.0;
  static const double r20 = 20.0;
  static const double r24 = 24.0;
  static const double r28 = 28.0;
  static const double stadium = 999.0;

  static const BorderRadius br12 = BorderRadius.all(Radius.circular(r12));
  static const BorderRadius br16 = BorderRadius.all(Radius.circular(r16));
  static const BorderRadius br20 = BorderRadius.all(Radius.circular(r20));
  static const BorderRadius br24 = BorderRadius.all(Radius.circular(r24));
  static const BorderRadius br28 = BorderRadius.all(Radius.circular(r28));
  static const BorderRadius brStadium = BorderRadius.all(Radius.circular(stadium));
  static const BorderRadius sheetTop = BorderRadius.vertical(top: Radius.circular(r28));
}
