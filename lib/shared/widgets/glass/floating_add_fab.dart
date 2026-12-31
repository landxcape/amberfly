import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Standalone thumb-zone amber liquid-glass `+` FAB positioned above the floating
/// stadium dock so the dock keeps full comfortable width for all 4 navigation tabs.
class FloatingAddFab extends StatefulWidget {
  const FloatingAddFab({
    super.key,
    required this.semanticLabel,
    required this.semanticHint,
    required this.onTap,
    this.icon = Icons.add_rounded,
  });

  final String semanticLabel;
  final String semanticHint;
  final VoidCallback onTap;
  final IconData icon;

  @override
  State<FloatingAddFab> createState() => _FloatingAddFabState();
}

class _FloatingAddFabState extends State<FloatingAddFab> {
  final ValueNotifier<bool> _pressed = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _pressed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final duration = AppMotion.durationFor(context, AppMotion.quick);
    const fabRadius = BorderRadius.all(Radius.circular(18));
    const fabShape = RoundedSuperellipseBorder(borderRadius: fabRadius);

    return RepaintBoundary(
      child: Semantics(
        container: true,
        button: true,
        label: widget.semanticLabel,
        hint: widget.semanticHint,
        child: ValueListenableBuilder<bool>(
          valueListenable: _pressed,
          builder: (context, pressed, child) => AnimatedScale(
            scale: pressed ? AppMotion.pressScale : AppMotion.identityScale,
            duration: duration,
            curve: AppMotion.curve,
            child: child,
          ),
          child: RefractGlass.chrome(
            style: RefractGlassTheme.of(context).chrome.copyWith(
              borderRadius: fabRadius,
              tintColor: palette.accent,
              specularColor: Color.lerp(
                palette.accent,
                AppColors.glassSpecularLight,
                isDark ? 0.35 : 0.55,
              )!,
              baseOpacity: isDark ? 0.68 : 0.76,
              grainStrength: isDark ? 0.045 : 0.048,
            ),
            showShadow: false,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  widget.onTap();
                },
                onHighlightChanged: (v) => _pressed.value = v,
                customBorder: fabShape,
                child: SizedBox(
                  width: AppSpacing.floatingActionSize,
                  height: AppSpacing.floatingActionSize,
                  child: Icon(
                    widget.icon,
                    color: onPrimary,
                    size: AppSpacing.iconLg,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
