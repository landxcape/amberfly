import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Compact period-over-period delta badge pairing a directional arrow and text
/// label with semantic color (never color-only). Masks value when [obscured].
class AnalysisDeltaBadge extends StatelessWidget {
  const AnalysisDeltaBadge({
    super.key,
    required this.currentMinor,
    required this.previousMinor,
    required this.invertSentiment,
    this.obscured = false,
    this.compact = false,
  });

  final int currentMinor;
  final int previousMinor;

  /// When true (expenses), an increase is negative and a decrease is positive.
  /// When false (income/net), an increase is positive and a decrease is negative.
  final bool invertSentiment;
  final bool obscured;
  final bool compact;

  /// Returns `null` when there is no meaningful prior baseline to compare against.
  static bool hasBaseline(int currentMinor, int previousMinor) => previousMinor != 0;

  @override
  Widget build(BuildContext context) {
    if (!hasBaseline(currentMinor, previousMinor)) {
      return const SizedBox.shrink();
    }

    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    if (obscured) {
      return _BadgeContainer(
        bg: palette.raisedSurface,
        border: palette.border.withValues(alpha: 0.45),
        compact: compact,
        semanticLabel: 'analysis.vs_previous_period'.tr(namedArgs: {'delta': '••••'}),
        child: Text(
          '••••',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextTheme.tabular(
            (textTheme.labelSmall ?? const TextStyle()).copyWith(
              color: palette.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    final diff = currentMinor - previousMinor;
    if (diff == 0) {
      final flatLabel = 'analysis.same_as_prev'.tr();
      return _BadgeContainer(
        bg: palette.raisedSurface,
        border: palette.border.withValues(alpha: 0.45),
        compact: compact,
        semanticLabel: flatLabel,
        child: Text(
          '→ $flatLabel',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: (textTheme.labelSmall ?? const TextStyle()).copyWith(
            color: palette.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    final isUp = diff > 0;
    final pct = ((diff.abs() * 100) / previousMinor.abs()).round();
    final arrow = isUp ? '↑' : '↓';
    final isPositive = invertSentiment ? !isUp : isUp;
    final fg = isPositive ? palette.incomeText : palette.expenseText;
    final bg = isPositive ? palette.incomeBg : palette.expenseBg;
    final label = 'analysis.vs_previous_period'.tr(namedArgs: {'delta': '$arrow $pct%'});

    return _BadgeContainer(
      bg: bg,
      border: fg.withValues(alpha: 0.25),
      compact: compact,
      semanticLabel: label,
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextTheme.tabular(
          (textTheme.labelSmall ?? const TextStyle()).copyWith(
            color: fg,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _BadgeContainer extends StatelessWidget {
  const _BadgeContainer({
    required this.bg,
    required this.border,
    required this.compact,
    required this.semanticLabel,
    required this.child,
  });

  final Color bg;
  final Color border;
  final bool compact;
  final String semanticLabel;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? AppSpacing.s6 : AppSpacing.s8,
          vertical: AppSpacing.s2,
        ),
        decoration: ShapeDecoration(
          color: bg,
          shape: RoundedSuperellipseBorder(
            borderRadius: AppRadius.brStadium,
            side: BorderSide(color: border, width: AppSpacing.hairlineBorder),
          ),
        ),
        child: child,
      ),
    );
  }
}
