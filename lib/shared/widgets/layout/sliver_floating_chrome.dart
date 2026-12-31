import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:material_ui/material_ui.dart';

/// Lifecycle phase passed to [RefreshIndicatorBuilder] during pull-to-refresh.
enum AmberflyRefreshPhase { idle, pulling, armed, refreshing }

/// Builds the visual indicator displayed by [AmberflyRefreshHost].
typedef RefreshIndicatorBuilder = Widget Function(
  BuildContext context,
  AmberflyRefreshPhase phase,
  double progress,
);

/// Overscroll-driven pull-to-refresh host with a swappable [indicatorBuilder].
///
/// Never mutates `scrollOffsetCorrection` or `layoutExtent`, and uses a
/// [ValueNotifier] instead of `setState` during pull gestures so pinned sliver
/// headers stay completely continuous without any trigger/release jump.
class AmberflyRefreshHost extends StatefulWidget {
  const AmberflyRefreshHost({
    super.key,
    required this.onRefresh,
    required this.topInset,
    required this.child,
    this.triggerDistance = 88.0,
    this.indicatorBuilder = defaultGlassIndicator,
  });

  final Future<void> Function() onRefresh;
  final double topInset;
  final Widget child;
  final double triggerDistance;
  final RefreshIndicatorBuilder indicatorBuilder;

  /// Default frosted squircle pill with an amber circular progress ring.
  static Widget defaultGlassIndicator(
    BuildContext context,
    AmberflyRefreshPhase phase,
    double progress,
  ) {
    final palette = AmberflyThemeExtension.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRefreshing = phase == AmberflyRefreshPhase.refreshing;
    return GrainSurface(
      borderRadius: AppRadius.brStadium,
      color: palette.bg.withValues(alpha: isDark ? 0.90 : 0.94),
      borderSide: BorderSide(
        color: palette.border.withValues(
          alpha: phase == AmberflyRefreshPhase.armed || isRefreshing
              ? 0.85
              : 0.55,
        ),
        width: AppSpacing.hairlineBorder,
      ),
      grainStrength: isDark ? 0.045 : 0.036,
      padding: const EdgeInsets.all(AppSpacing.s8),
      child: SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2.2,
          color: palette.accent,
          value: isRefreshing ? null : progress.clamp(0.0, 1.0),
        ),
      ),
    );
  }

  @override
  State<AmberflyRefreshHost> createState() => _AmberflyRefreshHostState();
}

class _AmberflyRefreshHostState extends State<AmberflyRefreshHost> {
  final ValueNotifier<({AmberflyRefreshPhase phase, double progress})> _state =
      ValueNotifier((phase: AmberflyRefreshPhase.idle, progress: 0.0));
  bool _inFlight = false;

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0 ||
        notification.metrics.axis != Axis.vertical ||
        _inFlight) {
      return false;
    }

    if (notification is ScrollUpdateNotification) {
      final rawPull =
          notification.metrics.minScrollExtent - notification.metrics.pixels;
      if (notification.dragDetails != null) {
        if (rawPull <= 0) {
          _emit(AmberflyRefreshPhase.idle, 0.0);
        } else {
          final progress = (rawPull / widget.triggerDistance).clamp(0.0, 1.0);
          _emit(
            rawPull >= widget.triggerDistance
                ? AmberflyRefreshPhase.armed
                : AmberflyRefreshPhase.pulling,
            progress,
          );
        }
      } else if (_state.value.phase == AmberflyRefreshPhase.armed) {
        _triggerRefresh();
      } else if (_state.value.phase == AmberflyRefreshPhase.pulling) {
        final progress = (rawPull / widget.triggerDistance).clamp(0.0, 1.0);
        _emit(
          rawPull <= 0
              ? AmberflyRefreshPhase.idle
              : AmberflyRefreshPhase.pulling,
          rawPull <= 0 ? 0.0 : progress,
        );
      }
    } else if (notification is UserScrollNotification &&
        notification.direction == ScrollDirection.idle) {
      if (_state.value.phase == AmberflyRefreshPhase.armed) {
        _triggerRefresh();
      }
    } else if (notification is ScrollEndNotification) {
      if (_state.value.phase == AmberflyRefreshPhase.armed) {
        _triggerRefresh();
      } else if (_state.value.phase == AmberflyRefreshPhase.pulling) {
        _emit(AmberflyRefreshPhase.idle, 0.0);
      }
    }
    return false;
  }

  void _emit(AmberflyRefreshPhase phase, double progress) {
    final prev = _state.value;
    if (prev.phase == phase && (prev.progress - progress).abs() < 0.005) return;
    _state.value = (phase: phase, progress: progress);
  }

  Future<void> _triggerRefresh() async {
    if (_inFlight) return;
    _inFlight = true;
    _state.value = (phase: AmberflyRefreshPhase.refreshing, progress: 1.0);
    try {
      await widget.onRefresh();
    } finally {
      _inFlight = false;
      if (mounted) {
        _state.value = (phase: AmberflyRefreshPhase.idle, progress: 0.0);
      }
    }
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: _onScrollNotification,
          child: widget.child,
        ),
        Positioned(
          top: widget.topInset + AppSpacing.s8,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: Center(
              child: ValueListenableBuilder<
                  ({AmberflyRefreshPhase phase, double progress})>(
                valueListenable: _state,
                builder: (context, value, _) {
                  final visible = value.phase != AmberflyRefreshPhase.idle;
                  final isSettling =
                      value.phase == AmberflyRefreshPhase.idle ||
                          value.phase == AmberflyRefreshPhase.refreshing;
                  final duration = isSettling
                      ? AppMotion.durationFor(
                          context,
                          visible ? AppMotion.standard : AppMotion.exit,
                        )
                      : Duration.zero;
                  final curve =
                      visible ? AppMotion.enterCurve : AppMotion.exitCurve;
                  final t = value.progress.clamp(0.0, 1.0);

                  return AnimatedOpacity(
                    opacity: visible ? t : 0.0,
                    duration: duration,
                    curve: curve,
                    child: AnimatedSlide(
                      offset: visible
                          ? Offset(0, -0.6 * (1.0 - t))
                          : const Offset(0, -0.6),
                      duration: duration,
                      curve: curve,
                      child: AnimatedScale(
                        scale: visible ? 0.84 + 0.16 * t : 0.84,
                        duration: duration,
                        curve: curve,
                        child: widget.indicatorBuilder(
                          context,
                          value.phase,
                          t,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Pinned status-bar spacer sliver. Callers skip when `height <= 0`.
class SliverTopInsetSpacer extends StatelessWidget {
  const SliverTopInsetSpacer(this.height, {super.key});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _TopInsetSpacerDelegate(height),
    );
  }
}

class _TopInsetSpacerDelegate extends SliverPersistentHeaderDelegate {
  const _TopInsetSpacerDelegate(this.height);

  final double height;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) =>
      SizedBox(height: height);

  @override
  bool shouldRebuild(covariant _TopInsetSpacerDelegate oldDelegate) =>
      oldDelegate.height != height;
}

/// Pinned sliver bar with unconstrained vertical overflow so dynamic child
/// heights never trigger layout overflows.
class SliverPinnedBar extends StatelessWidget {
  const SliverPinnedBar({
    super.key,
    required this.height,
    required this.child,
  });

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _PinnedBarDelegate(height: height, child: child),
    );
  }
}

class _PinnedBarDelegate extends SliverPersistentHeaderDelegate {
  const _PinnedBarDelegate({
    required this.height,
    required this.child,
  });

  final double height;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) =>
      OverflowBox(
        minHeight: 0,
        maxHeight: double.infinity,
        alignment: Alignment.topCenter,
        child: child,
      );

  @override
  bool shouldRebuild(covariant _PinnedBarDelegate oldDelegate) =>
      oldDelegate.height != height || oldDelegate.child != child;
}

/// Soft top fade behind the status bar so edge-to-edge scrolling content
/// clears system icons cleanly.
class StatusBarFadeOverlay extends StatelessWidget {
  const StatusBarFadeOverlay({
    super.key,
    required this.topInset,
  });

  final double topInset;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: topInset + AppSpacing.s20,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: ShapeDecoration(
            shape: const RoundedSuperellipseBorder(),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.58, 1.0],
              colors: [
                palette.bg,
                palette.bg.withValues(alpha: 0.85),
                palette.bg.withValues(alpha: 0.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Boxless scrolling page header matching `HomeScreen` (`Records`).
class ScrollingPageHeader extends StatelessWidget {
  const ScrollingPageHeader({
    super.key,
    required this.title,
    this.syncStatusPill,
    this.actions = const <Widget>[],
  });

  final String title;
  final Widget? syncStatusPill;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.floatingHeaderTopMargin,
        AppSpacing.s4,
        AppSpacing.s0,
      ),
      child: SizedBox(
        height: AppSpacing.floatingHeaderHeight,
        child: Row(
          children: [
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Semantics(
                      header: true,
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleLarge?.copyWith(
                          color: palette.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  ?syncStatusPill,
                ],
              ),
            ),
            ...actions,
          ],
        ),
      ),
    );
  }
}

EdgeInsets dockClearedSnackBarMargin(BuildContext context) =>
    EdgeInsets.fromLTRB(
      AppSpacing.screenHorizontal,
      AppSpacing.s0,
      AppSpacing.screenHorizontal,
      MediaQuery.paddingOf(context).bottom +
          AppSpacing.floatingSnackBarBottomMargin,
    );
