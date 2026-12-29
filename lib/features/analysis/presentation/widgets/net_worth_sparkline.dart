import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Calm CustomPainter 30-day net worth trend sparkline
/// with min/max tabular labels and interactive tap/drag scrubbing.
class NetWorthSparkline extends StatefulWidget {
  const NetWorthSparkline({
    super.key,
    required this.pointsMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    this.obscured = false,
  });

  final List<int> pointsMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;

  @override
  State<NetWorthSparkline> createState() => _NetWorthSparklineState();
}

class _NetWorthSparklineState extends State<NetWorthSparkline> {
  final ValueNotifier<int?> _scrubIndex = ValueNotifier<int?>(null);

  @override
  void dispose() {
    _scrubIndex.dispose();
    super.dispose();
  }

  void _updateScrub(double dx, double width) {
    final len = widget.pointsMinor.length;
    if (len < 2 || width <= 0) return;
    final ratio = (dx / width).clamp(0.0, 1.0);
    final idx = (ratio * (len - 1)).round().clamp(0, len - 1);
    if (idx != _scrubIndex.value) {
      _scrubIndex.value = idx;
    }
  }

  void _clearScrub() {
    if (_scrubIndex.value != null) {
      _scrubIndex.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final pointsMinor = widget.pointsMinor;

    if (pointsMinor.isEmpty) {
      return const SizedBox.shrink();
    }

    var minVal = pointsMinor.first;
    var maxVal = pointsMinor.first;
    for (final p in pointsMinor) {
      if (p < minVal) minVal = p;
      if (p > maxVal) maxVal = p;
    }

    final baselineMin = minVal < 0 ? minVal : 0;
    final baselineMax = maxVal > 0 ? maxVal : (minVal < 0 ? 0 : 1);

    String formatValue(int minor) => widget.obscured
        ? '••••'
        : MoneyUtils.format(
            minor,
            currencyCode: widget.currencyCode,
            currencySymbol: widget.currencySymbol,
            decimalPlaces: widget.decimalPlaces,
          );

    final baselineLabel = formatValue(baselineMin);
    final minLabel = formatValue(minVal);
    final maxLabel = formatValue(maxVal);

    final isUp = pointsMinor.last >= pointsMinor.first;
    final lineColor = isUp ? palette.income : palette.expense;

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br16,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'analysis.net_worth_trend'.tr(),
                  style: textTheme.labelMedium,
                ),
              ),
              ValueListenableBuilder<int?>(
                valueListenable: _scrubIndex,
                builder: (context, scrubIdx, _) {
                  final activeIdx = (scrubIdx != null && scrubIdx < pointsMinor.length)
                      ? scrubIdx
                      : null;
                  final displayValue =
                      activeIdx != null ? pointsMinor[activeIdx] : pointsMinor.last;
                  return Text(
                    formatValue(displayValue),
                    style: AppTextTheme.tabular(
                      (textTheme.bodyLarge ?? const TextStyle()).copyWith(
                        fontWeight: FontWeight.w600,
                        color: palette.textPrimary,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s12),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (d) => _updateScrub(d.localPosition.dx, width),
                onTapUp: (_) => _clearScrub(),
                onTapCancel: _clearScrub,
                onHorizontalDragStart: (d) => _updateScrub(d.localPosition.dx, width),
                onHorizontalDragUpdate: (d) => _updateScrub(d.localPosition.dx, width),
                onHorizontalDragEnd: (_) => _clearScrub(),
                onHorizontalDragCancel: _clearScrub,
                child: SizedBox(
                  height: 64,
                  width: width,
                  child: Semantics(
                    label: '${'analysis.net_worth_trend'.tr()}, $minLabel – $maxLabel',
                    child: ValueListenableBuilder<int?>(
                      valueListenable: _scrubIndex,
                      builder: (context, scrubIdx, _) {
                        final activeIdx = (scrubIdx != null && scrubIdx < pointsMinor.length)
                            ? scrubIdx
                            : null;
                        return CustomPaint(
                          painter: _SparklinePainter(
                            points: pointsMinor,
                            minVal: baselineMin,
                            maxVal: baselineMax,
                            lineColor: lineColor,
                            fillColor: lineColor.withValues(alpha: 0.12),
                            indicatorColor: palette.border,
                            scrubIndex: activeIdx,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.s8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                baselineLabel,
                style: AppTextTheme.tabular(
                  (textTheme.labelSmall ?? const TextStyle()).copyWith(color: palette.textTertiary),
                ),
              ),
              Text(
                maxLabel,
                style: AppTextTheme.tabular(
                  (textTheme.labelSmall ?? const TextStyle()).copyWith(color: palette.textTertiary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({
    required this.points,
    required this.minVal,
    required this.maxVal,
    required this.lineColor,
    required this.fillColor,
    required this.indicatorColor,
    this.scrubIndex,
  });

  final List<int> points;
  final int minVal;
  final int maxVal;
  final Color lineColor;
  final Color fillColor;
  final Color indicatorColor;
  final int? scrubIndex;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final span = maxVal - minVal;
    const verticalPad = AppSpacing.s4;
    final drawableHeight = (size.height - verticalPad * 2).clamp(1.0, size.height);
    final stepX = size.width / (points.length - 1);

    final linePath = Path();
    Offset? lastPoint;
    Offset? scrubPoint;

    for (var i = 0; i < points.length; i++) {
      final x = i * stepX;
      final normalized = span == 0 ? 0.5 : (points[i] - minVal) / span;
      final y = verticalPad + drawableHeight * (1.0 - normalized);
      final pt = Offset(x, y);
      if (i == 0) {
        linePath.moveTo(pt.dx, pt.dy);
      } else {
        linePath.lineTo(pt.dx, pt.dy);
      }
      if (scrubIndex == i) scrubPoint = pt;
      lastPoint = pt;
    }

    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    if (scrubPoint != null) {
      canvas.drawLine(
        Offset(scrubPoint.dx, 0),
        Offset(scrubPoint.dx, size.height),
        Paint()
          ..color = indicatorColor
          ..strokeWidth = 1.0,
      );
      canvas.drawCircle(scrubPoint, 5.0, Paint()..color = lineColor);
    } else if (lastPoint != null) {
      canvas.drawCircle(lastPoint, 3.5, Paint()..color = lineColor);
    }
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.minVal != minVal ||
        oldDelegate.maxVal != maxVal ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.indicatorColor != indicatorColor ||
        oldDelegate.scrubIndex != scrubIndex;
  }
}
