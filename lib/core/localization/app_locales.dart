import 'package:material_ui/material_ui.dart';

enum AppLocales {
  en(Locale('en', 'US')),
  ne(Locale('ne', 'NP'));

  const AppLocales(this.locale);
  final Locale locale;

  static List<Locale> get supported => values.map((e) => e.locale).toList();
  static String get path => 'assets/translations';
}
