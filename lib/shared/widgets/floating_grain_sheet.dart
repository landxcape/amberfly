import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:material_ui/material_ui.dart';

Future<T?> showFloatingGrainSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool useRootNavigator = true,
  bool isScrollControlled = true,
  bool isDismissible = true,
  bool enableDrag = true,
}) =>
    showModalBottomSheet<T>(
      context: context,
      useRootNavigator: useRootNavigator,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: AppColors.transparent,
      builder: builder,
    );

/// Shared floating modal sheet card rendered with lightweight [GrainSurface].
///
/// Insets the card on all edges with nothing outside it (dimmed scrim only),
/// lifts cleanly above the soft keyboard or gesture bar, standardizes the top
/// drag handle, and keeps continuous all-corner squircle geometry (`AppRadius.br24`).
class FloatingGrainSheet extends StatelessWidget {
  const FloatingGrainSheet({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.maxHeightFactor,
    this.showHandle = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? maxHeightFactor;
  final bool showHandle;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mq = MediaQuery.of(context);
    final bottomOffset = math.max(mq.padding.bottom, mq.viewInsets.bottom);

    final content = showHandle
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.s12),
              Center(
                child: Container(
                  width: AppSpacing.s40,
                  height: AppSpacing.s4,
                  decoration: ShapeDecoration(
                    color: palette.textTertiary.withValues(alpha: 0.45),
                    shape: const StadiumBorder(),
                  ),
                ),
              ),
              Flexible(child: child),
            ],
          )
        : child;

    Widget card = ClipRSuperellipse(
      borderRadius: AppRadius.br24,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: GrainSurface(
          borderRadius: AppRadius.br24,
          color: Color.lerp(
            palette.raisedSurface,
            palette.accentContainer,
            isDark ? 0.12 : 0.18,
          )!
              .withValues(alpha: isDark ? 0.42 : 0.56),
          borderSide: BorderSide(
            color: palette.border.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
          grainStrength: isDark ? 0.045 : 0.036,
          padding: padding,
          child: content,
        ),
      ),
    );

    if (maxHeightFactor != null) {
      card = ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: mq.size.height * maxHeightFactor!,
        ),
        child: card,
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.s16,
        mq.padding.top + AppSpacing.s12,
        AppSpacing.s16,
        AppSpacing.s16 + bottomOffset,
      ),
      child: card,
    );
  }
}
