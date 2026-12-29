import 'dart:async';

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/magnetic_scrub/magnetic_scrub.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class StadiumDockItem {
  const StadiumDockItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.semanticHint,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String semanticHint;
}

/// Bottom floating frosted-glass stadium navigation dock (3-4 destinations).
/// When [pageOffset] is provided (e.g. from a `PageController`), the active
/// pill tracks horizontal tab swipes continuously without lag.
class FloatingStadiumDock extends StatelessWidget {
  const FloatingStadiumDock({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.pageOffset,
  });

  final List<StadiumDockItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final double? pageOffset;

  static const MethodChannel _hapticsChannel =
      MethodChannel('np.com.shakyapurna.amberfly/haptics');

  static void _triggerStopHaptic() {
    unawaited(
      _hapticsChannel.invokeMethod<void>('tick').catchError(
        (_) {},
        test: (e) => e is MissingPluginException,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = palette.accent;
    final activeTextColor = isDark ? palette.textPrimary : palette.accentText;
    final activeIconColor = isDark ? accent : palette.accentText;
    final inactiveColor = palette.textSecondary;
    final duration = AppMotion.durationFor(context, AppMotion.standard);
    final maxIndex = items.isEmpty ? 0.0 : (items.length - 1).toDouble();
    final clampedPageOffset = pageOffset?.clamp(0.0, maxIndex).toDouble();

    const dockPadding = AppSpacing.s6;
    const outerR = 18.0;
    const innerR = outerR - dockPadding;
    const outerRadius = BorderRadius.all(Radius.circular(outerR));
    const innerRadius = BorderRadius.all(Radius.circular(innerR));
    const innerShape = RoundedSuperellipseBorder(
      borderRadius: innerRadius,
    );
    final pillBase = palette.accentContainer;
    final activePill = DecoratedBox(
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.28, 1.0],
          colors: [
            Color.lerp(pillBase, Colors.white, isDark ? 0.16 : 0.45)!
                .withValues(alpha: isDark ? 0.62 : 0.88),
            pillBase.withValues(alpha: isDark ? 0.46 : 0.72),
            pillBase.withValues(alpha: isDark ? 0.28 : 0.50),
          ],
        ),
        shape: const RoundedSuperellipseBorder(borderRadius: innerRadius),
      ),
    );

    return RefractGlass.chrome(
      borderRadius: outerRadius,
      padding: const EdgeInsets.all(dockPadding),
      child: SizedBox(
        height: AppSpacing.floatingDockHeight - AppSpacing.s12,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemCount = items.isEmpty ? 1 : items.length;
            final slotWidth = constraints.maxWidth / itemCount;

            return ScrubGesture(
              itemCount: itemCount < 2 ? 2 : itemCount,
              enabled: items.length >= 2,
              selectedIndex: selectedIndex.clamp(0, itemCount - 1),
              externalPosition: clampedPageOffset,
              onSelected: onSelected,
              onStopCrossed: _triggerStopHaptic,
              builder: (context, scrub, select) {
                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: scrub.isDragging ? Duration.zero : duration,
                      curve: AppMotion.curve,
                      left: scrub.position * slotWidth,
                      top: AppSpacing.s0,
                      bottom: AppSpacing.s0,
                      width: slotWidth,
                      child: activePill,
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < items.length; i++)
                          Expanded(
                            child: _DockItemButton(
                              item: items[i],
                              isSelected: i == selectedIndex,
                              activeColor: activeTextColor,
                              activeIconColor: activeIconColor,
                              inactiveColor: inactiveColor,
                              shape: innerShape,
                              onTap: () => select(i),
                            ),
                          ),
                      ],
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _DockItemButton extends StatelessWidget {
  const _DockItemButton({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.activeIconColor,
    required this.inactiveColor,
    required this.shape,
    required this.onTap,
  });

  final StadiumDockItem item;
  final bool isSelected;
  final Color activeColor;
  final Color activeIconColor;
  final Color inactiveColor;
  final ShapeBorder shape;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      container: true,
      button: true,
      selected: isSelected,
      label: item.label,
      hint: item.semanticHint,
      child: InkWell(
        onTap: onTap,
        customBorder: shape,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTouchTarget,
            minHeight: AppSpacing.minTouchTarget,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSelected ? item.selectedIcon : item.icon,
                size: AppSpacing.iconMd,
                color: isSelected ? activeIconColor : inactiveColor,
              ),
              const SizedBox(height: AppSpacing.s2),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelSmall?.copyWith(
                  color: isSelected ? activeColor : inactiveColor,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
