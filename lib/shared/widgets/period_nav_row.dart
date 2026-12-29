import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shared `< Period ▼ [Today] >` navigation row for Records and Analysis cards.
/// Adds directional label slide animation, light haptic ticks, long-press reset,
/// and a compact `Today` pill when viewing a non-current period.
class PeriodNavRow extends StatefulWidget {
  const PeriodNavRow({
    super.key,
    required this.period,
    this.onPrevious,
    this.onNext,
    this.onPeriodTap,
    this.onJumpToCurrent,
    this.trailing,
  });

  final PeriodRange period;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onPeriodTap;
  final VoidCallback? onJumpToCurrent;
  final Widget? trailing;

  @override
  State<PeriodNavRow> createState() => _PeriodNavRowState();
}

class _PeriodNavRowState extends State<PeriodNavRow> {
  int _direction = 1;
  final ValueNotifier<double> _dragOffset = ValueNotifier<double>(0);

  @override
  void dispose() {
    _dragOffset.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant PeriodNavRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldAnchor = oldWidget.period.start ?? oldWidget.period.anchor;
    final newAnchor = widget.period.start ?? widget.period.anchor;
    if (newAnchor != oldAnchor) {
      _direction = newAnchor.isAfter(oldAnchor) ? 1 : -1;
    }
  }

  void _handlePrev() {
    HapticFeedback.selectionClick();
    widget.onPrevious?.call();
  }

  void _handleNext() {
    HapticFeedback.selectionClick();
    widget.onNext?.call();
  }

  void _handleJumpCurrent() {
    HapticFeedback.selectionClick();
    widget.onJumpToCurrent?.call();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final canShift = widget.period.canShift;
    final canShiftPrev = canShift && widget.onPrevious != null;
    final canShiftNext = widget.period.canShiftNext() && widget.onNext != null;
    final showJumpToday =
        canShift && !widget.period.isCurrent() && widget.onJumpToCurrent != null;
    final animDuration = AppMotion.durationFor(context, AppMotion.quick);
    final label = widget.period.label();

    final labelContent = AnimatedSwitcher(
      duration: animDuration,
      switchInCurve: AppMotion.curve,
      switchOutCurve: AppMotion.curve,
      transitionBuilder: (child, animation) {
        final incoming = child.key == ValueKey<String>(label);
        final beginX = incoming ? 0.25 * _direction : -0.25 * _direction;
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(beginX, 0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: Row(
        key: ValueKey<String>(label),
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleMedium?.copyWith(color: palette.textPrimary),
            ),
          ),
          if (widget.onPeriodTap != null)
            Icon(
              Icons.arrow_drop_down_rounded,
              size: AppSpacing.iconSm,
              color: palette.textSecondary,
            ),
        ],
      ),
    );

    final trackedLabel = ValueListenableBuilder<double>(
      valueListenable: _dragOffset,
      builder: (context, offset, child) => TweenAnimationBuilder<double>(
        duration: offset == 0 ? animDuration : Duration.zero,
        curve: AppMotion.curve,
        tween: Tween<double>(end: offset),
        builder: (context, value, child) => Transform.translate(
          offset: Offset(value, 0),
          child: child,
        ),
        child: child,
      ),
      child: labelContent,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: !canShift
          ? null
          : (details) {
              final current = _dragOffset.value;
              final dx = details.delta.dx;
              final movingNext = current + dx < 0;
              final resistance = (movingNext && !canShiftNext) ? 0.15 : 0.45;
              _dragOffset.value = (current + dx * resistance).clamp(-56.0, 56.0);
            },
      onHorizontalDragCancel: () {
        if (_dragOffset.value != 0) _dragOffset.value = 0;
      },
      onHorizontalDragEnd: !canShift
          ? null
          : (details) {
              final velocity = details.primaryVelocity ?? 0;
              final offset = _dragOffset.value;
              _dragOffset.value = 0;
              if ((offset < -24 || velocity < -250) && canShiftNext) {
                _handleNext();
              } else if ((offset > 24 || velocity > 250) && canShiftPrev) {
                _handlePrev();
              }
            },
      child: Row(
        children: [
          Semantics(
            button: true,
            enabled: canShiftPrev,
            label: 'common.previous_period'.tr(),
            child: IconButton(
              onPressed: canShiftPrev ? _handlePrev : null,
              tooltip: 'common.previous_period'.tr(),
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minTouchTarget,
                minHeight: AppSpacing.minTouchTarget,
              ),
              icon: Icon(
                Icons.chevron_left_rounded,
                color: canShiftPrev ? palette.textPrimary : palette.textTertiary,
              ),
            ),
          ),
          Expanded(
            child: widget.onPeriodTap == null
                ? Center(child: trackedLabel)
                : Semantics(
                    button: true,
                    label: label,
                    hint: 'analysis.jump_month_hint'.tr(),
                    child: InkWell(
                      onTap: widget.onPeriodTap,
                      onLongPress: showJumpToday ? _handleJumpCurrent : null,
                      borderRadius: AppRadius.br12,
                      child: Container(
                        constraints: const BoxConstraints(
                          minHeight: AppSpacing.minTouchTarget,
                        ),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                        child: trackedLabel,
                      ),
                    ),
                  ),
          ),
          if (showJumpToday)
            Semantics(
              button: true,
              label: 'period.jump_current'.tr(),
              child: InkWell(
                onTap: _handleJumpCurrent,
                borderRadius: AppRadius.brStadium,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTouchTarget,
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s8,
                        vertical: AppSpacing.s4,
                      ),
                      decoration: ShapeDecoration(
                        color: palette.accentContainer,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(
                        'period.jump_current'.tr(),
                        style: textTheme.labelSmall?.copyWith(
                          color: palette.accentText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          Semantics(
            button: true,
            enabled: canShiftNext,
            label: 'common.next_period'.tr(),
            child: IconButton(
              onPressed: canShiftNext ? _handleNext : null,
              tooltip: 'common.next_period'.tr(),
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minTouchTarget,
                minHeight: AppSpacing.minTouchTarget,
              ),
              icon: Icon(
                Icons.chevron_right_rounded,
                color: canShiftNext ? palette.textPrimary : palette.textTertiary,
              ),
            ),
          ),
          if (widget.trailing != null) widget.trailing!,
        ],
      ),
    );
  }
}
