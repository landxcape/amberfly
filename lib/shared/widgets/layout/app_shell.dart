import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/shared/widgets/glass/floating_add_fab.dart';
import 'package:amberfly/shared/widgets/glass/floating_stadium_dock.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Full-screen edge-to-edge shell with a full-width floating frosted-glass
/// 4-tab stadium dock (`Records`, `Analysis`, `Accounts`, `More`) and a
/// standalone thumb-zone amber `+` FAB positioned above the dock.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onSelectTab,
    required this.onQuickAdd,
    this.pageOffset,
  });

  final Widget child;
  final int selectedIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onQuickAdd;
  final double? pageOffset;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const double _topRevealOffset = 16.0;
  bool _fabVisible = true;

  @override
  void didUpdateWidget(covariant AppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != oldWidget.selectedIndex && !_fabVisible) {
      _fabVisible = true;
    }
  }

  void _setFabVisible(bool visible) {
    if (_fabVisible == visible) return;
    setState(() => _fabVisible = visible);
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    if (notification.metrics.pixels <= _topRevealOffset) {
      _setFabVisible(true);
      return false;
    }
    if (notification is UserScrollNotification) {
      if (notification.direction == ScrollDirection.reverse) {
        _setFabVisible(false);
      } else if (notification.direction == ScrollDirection.forward) {
        _setFabVisible(true);
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final dockBottom = bottomInset + AppSpacing.floatingDockBottomMargin;
    final fabBottom = dockBottom +
        AppSpacing.floatingDockHeight +
        AppSpacing.floatingFabBottomGap;
    final fabDuration = AppMotion.durationFor(
      context,
      _fabVisible ? AppMotion.standard : AppMotion.exit,
    );

    final items = <StadiumDockItem>[
      StadiumDockItem(
        label: 'nav.records_tab'.tr(),
        icon: Icons.receipt_long_outlined,
        selectedIcon: Icons.receipt_long_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
      StadiumDockItem(
        label: 'nav.analysis_tab'.tr(),
        icon: Icons.bar_chart_outlined,
        selectedIcon: Icons.bar_chart_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
      StadiumDockItem(
        label: 'nav.accounts'.tr(),
        icon: Icons.account_balance_wallet_outlined,
        selectedIcon: Icons.account_balance_wallet_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
      StadiumDockItem(
        label: 'nav.more_tab'.tr(),
        icon: Icons.grid_view_outlined,
        selectedIcon: Icons.grid_view_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: NotificationListener<ScrollNotification>(
              onNotification: _onScrollNotification,
              child: widget.child,
            ),
          ),
          Positioned(
            left: AppSpacing.screenHorizontal,
            right: AppSpacing.screenHorizontal,
            bottom: fabBottom,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSpacing.maxContentWidth,
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: IgnorePointer(
                    ignoring: !_fabVisible,
                    child: AnimatedScale(
                      scale: _fabVisible ? 1.0 : 0.72,
                      duration: fabDuration,
                      curve: _fabVisible
                          ? AppMotion.curve
                          : AppMotion.exitCurve,
                      child: AnimatedOpacity(
                        opacity: _fabVisible ? 1.0 : 0.0,
                        duration: fabDuration,
                        curve: AppMotion.curve,
                        child: FloatingAddFab(
                          semanticLabel: 'nav.quick_add'.tr(),
                          semanticHint: 'nav.quick_add_hint'.tr(),
                          onTap: widget.onQuickAdd,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: AppSpacing.screenHorizontal,
            right: AppSpacing.screenHorizontal,
            bottom: dockBottom,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSpacing.maxContentWidth,
                ),
                child: RepaintBoundary(
                  child: FloatingStadiumDock(
                    items: items,
                    selectedIndex: widget.selectedIndex,
                    pageOffset: widget.pageOffset,
                    onSelected: widget.onSelectTab,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
