import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:material_ui/material_ui.dart';

int flowBarNiceCeiling(int rawMax, int decimalPlaces) {
  if (rawMax <= 0) return 100;
  final scale = _pow10(decimalPlaces);
  final major = rawMax / scale;
  final step = major <= 100
      ? 25
      : major <= 500
          ? 100
          : major <= 2000
              ? 500
              : major <= 10000
                  ? 2000
                  : major <= 50000
                      ? 10000
                      : major <= 200000
                          ? 50000
                          : 100000;
  final ceilMajor = ((major / step).ceil()) * step;
  return ceilMajor * scale;
}

String flowBarCompactAmount(int minor, int decimalPlaces) {
  final value = minor / _pow10(decimalPlaces);
  if (value == 0) return '0';
  if (value.abs() >= 1000000) {
    final s = value / 1000000;
    return '${s == s.roundToDouble() ? s.toStringAsFixed(0) : s.toStringAsFixed(1)}M';
  }
  if (value.abs() >= 1000) {
    final s = value / 1000;
    return '${s == s.roundToDouble() ? s.toStringAsFixed(0) : s.toStringAsFixed(1)}k';
  }
  return value.toStringAsFixed(0);
}

int _pow10(int exp) {
  var result = 1;
  for (var i = 0; i < exp; i++) {
    result *= 10;
  }
  return result;
}

class FlowBarLegendItem extends StatelessWidget {
  const FlowBarLegendItem({
    super.key,
    required this.color,
    required this.label,
    required this.value,
    this.isLine = false,
  });

  final Color color;
  final String label;
  final String value;
  final bool isLine;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLine)
          Container(
            width: AppSpacing.s12,
            height: 2,
            color: color.withValues(alpha: 0.8),
          )
        else
          Container(
            width: AppSpacing.s8,
            height: AppSpacing.s8,
            decoration: ShapeDecoration(
              color: color,
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(AppSpacing.s2),
              ),
            ),
          ),
        const SizedBox(width: AppSpacing.s6),
        Text(label, style: textTheme.labelSmall?.copyWith(color: palette.textSecondary)),
        const SizedBox(width: AppSpacing.s4),
        Text(
          value,
          style: AppTextTheme.tabular(
            (textTheme.labelSmall ?? const TextStyle()).copyWith(
              color: palette.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class PairedCashflowPainter extends CustomPainter {
  PairedCashflowPainter({
    required this.expenseBars,
    required this.incomeBars,
    required this.maxMinor,
    required this.avgMinor,
    required this.activeIndex,
    required this.topPad,
    required this.expenseColor,
    required this.incomeColor,
    required this.gridColor,
    required this.highlightColor,
    required this.avgLineColor,
  });

  final List<FlowBarItem> expenseBars;
  final List<FlowBarItem>? incomeBars;
  final int maxMinor;
  final int avgMinor;
  final int activeIndex;
  final double topPad;
  final Color expenseColor;
  final Color incomeColor;
  final Color gridColor;
  final Color highlightColor;
  final Color avgLineColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (expenseBars.isEmpty || maxMinor <= 0) return;

    final chartHeight = (size.height - topPad).clamp(1.0, size.height);
    final slotWidth = size.width / expenseBars.length;

    // Soft highlight band behind the active month slot
    final bandRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(slotWidth * activeIndex + 2, topPad - 4, slotWidth - 4, chartHeight + 4),
      topLeft: const Radius.circular(AppRadius.r12),
      topRight: const Radius.circular(AppRadius.r12),
    );
    canvas.drawRRect(bandRect, Paint()..color = highlightColor);

    // Subtle hairline horizontal gridlines (top, mid, baseline)
    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.7)
      ..strokeWidth = 1.0;
    for (final frac in const <double>[0.0, 0.5, 1.0]) {
      final y = topPad + chartHeight * frac;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Open-air rounded-top capsule bars (no muddy background tracks!)
    const barRadius = Radius.circular(AppSpacing.s6);
    final paired = incomeBars != null;
    final singleBarWidth = paired
        ? (slotWidth * 0.28).clamp(7.0, 14.0)
        : (slotWidth * 0.42).clamp(12.0, 24.0);
    const pairGap = 3.0;

    for (var i = 0; i < expenseBars.length; i++) {
      final isSelected = i == activeIndex;
      final alpha = isSelected ? 1.0 : 0.42;
      final centerX = slotWidth * i + slotWidth / 2;

      if (paired) {
        _drawBar(
          canvas,
          left: centerX - pairGap / 2 - singleBarWidth,
          width: singleBarWidth,
          baselineY: size.height,
          chartHeight: chartHeight,
          valueMinor: incomeBars![i].amountMinor,
          color: incomeColor.withValues(alpha: alpha),
          radius: barRadius,
        );
        _drawBar(
          canvas,
          left: centerX + pairGap / 2,
          width: singleBarWidth,
          baselineY: size.height,
          chartHeight: chartHeight,
          valueMinor: expenseBars[i].amountMinor,
          color: expenseColor.withValues(alpha: alpha),
          radius: barRadius,
        );
      } else {
        _drawBar(
          canvas,
          left: centerX - singleBarWidth / 2,
          width: singleBarWidth,
          baselineY: size.height,
          chartHeight: chartHeight,
          valueMinor: expenseBars[i].amountMinor,
          color: expenseColor.withValues(alpha: alpha),
          radius: barRadius,
        );
      }
    }

    // Dashed horizontal average-expense line
    if (avgMinor > 0 && avgMinor <= maxMinor) {
      final y = size.height - chartHeight * (avgMinor / maxMinor);
      final dashPaint = Paint()
        ..color = avgLineColor
        ..strokeWidth = 1.25;
      const dashWidth = 5.0;
      const dashSpace = 4.0;
      var x = 0.0;
      while (x < size.width) {
        final endX = (x + dashWidth).clamp(0.0, size.width);
        canvas.drawLine(Offset(x, y), Offset(endX, y), dashPaint);
        x += dashWidth + dashSpace;
      }
    }
  }

  void _drawBar(
    Canvas canvas, {
    required double left,
    required double width,
    required double baselineY,
    required double chartHeight,
    required int valueMinor,
    required Color color,
    required Radius radius,
  }) {
    final ratio = (valueMinor / maxMinor).clamp(0.0, 1.0);
    if (ratio <= 0) return;
    final h = (chartHeight * ratio).clamp(3.0, chartHeight);
    final rect = RRect.fromRectAndCorners(
      Rect.fromLTWH(left, baselineY - h, width, h),
      topLeft: radius,
      topRight: radius,
    );
    canvas.drawRRect(rect, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant PairedCashflowPainter oldDelegate) {
    return oldDelegate.expenseBars != expenseBars ||
        oldDelegate.incomeBars != incomeBars ||
        oldDelegate.maxMinor != maxMinor ||
        oldDelegate.avgMinor != avgMinor ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.expenseColor != expenseColor ||
        oldDelegate.incomeColor != incomeColor ||
        oldDelegate.gridColor != gridColor;
  }
}
