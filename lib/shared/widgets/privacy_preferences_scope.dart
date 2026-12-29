import 'package:material_ui/material_ui.dart';

/// App-wide persisted privacy preference scope backed by Drift `app_settings`.
/// Provided above [MaterialApp.router] so every tab, pushed route, and root
/// bottom sheet shares the same reactive `hideBalances` value.
class PrivacyPreferencesScope extends InheritedWidget {
  const PrivacyPreferencesScope({
    super.key,
    required this.hideBalances,
    required this.onChanged,
    required super.child,
  });

  final bool hideBalances;
  final ValueChanged<bool> onChanged;

  static PrivacyPreferencesScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<PrivacyPreferencesScope>();
  }

  static bool isHiddenOf(BuildContext context) {
    return maybeOf(context)?.hideBalances ?? false;
  }

  static void setHidden(BuildContext context, bool value) {
    maybeOf(context)?.onChanged(value);
  }

  static void toggle(BuildContext context) {
    final scope = maybeOf(context);
    scope?.onChanged(!scope.hideBalances);
  }

  @override
  bool updateShouldNotify(PrivacyPreferencesScope oldWidget) {
    return hideBalances != oldWidget.hideBalances;
  }
}
