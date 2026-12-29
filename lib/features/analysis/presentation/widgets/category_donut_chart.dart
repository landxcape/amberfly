import 'dart:math' as math;

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_delta_badge.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Interactive Donut/Ring chart showing top 5 categories + "Other" using the
/// muted Warm Charcoal finance palette from [AmberflyThemeExtension].
class CategoryDonutChart extends StatefulWidget {
  const CategoryDonutChart({
    super.key,
    required this.items,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.isExpense,
    this.obscured = false,
  });

  final List<CategoryBreakdownItem> items;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool isExpense;
  final bool obscured;

  @override
  State<CategoryDonutChart> createState() => _CategoryDonutChartState();
}

class _CategoryDonutChartState extends State<CategoryDonutChart> {
  static const int _maxSlices = 5;
  static const double _ringSize = 188.0;
  static const double _strokeWidth = 22.0;

  int _dataVersion = 0;
  final ValueNotifier<({int version, int? index})> _selection =
      ValueNotifier<({int version, int? index})>((version: 0, index: null));

  @override
  void didUpdateWidget(covariant CategoryDonutChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items != widget.items || oldWidget.isExpense != widget.isExpense) {
      _dataVersion += 1;
    }
  }

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  int? get _currentSelectedIndex =>
      _selection.value.version == _dataVersion ? _selection.value.index : null;

  void _selectIndex(int? index) {
    _selection.value = (version: _dataVersion, index: index);
  }

  List<_DonutSlice> _buildSlices(AmberflyThemeExtension palette) {
    final colors = widget.isExpense
        ? <Color>[
            palette.accent,
            palette.secondary,
            palette.expense,
            palette.income,
            palette.pending,
            palette.textTertiary,
          ]
        : <Color>[
            palette.income,
            palette.secondary,
            palette.accent,
            palette.pending,
            palette.expense,
            palette.textTertiary,
          ];

    final slices = <_DonutSlice>[];
    final sorted = widget.items;
    final topCount = sorted.length > _maxSlices ? _maxSlices : sorted.length;

    for (var i = 0; i < topCount; i++) {
      final item = sorted[i];
      final label = item.id == AnalysisLocalDataSourceImpl.uncategorizedId
          ? 'common.uncategorized'.tr()
          : item.name;
      slices.add(
        _DonutSlice(
          label: label,
          amountMinor: item.amountMinor,
          prevAmountMinor: item.prevAmountMinor,
          shareBasisPoints: item.shareBasisPoints,
          transactionCount: item.transactionCount,
          color: colors[i % colors.length],
        ),
      );
    }

    if (sorted.length > _maxSlices) {
      var otherAmount = 0;
      var otherPrev = 0;
      var otherBp = 0;
      var otherTx = 0;
      for (var i = _maxSlices; i < sorted.length; i++) {
        otherAmount += sorted[i].amountMinor;
        otherPrev += sorted[i].prevAmountMinor;
        otherBp += sorted[i].shareBasisPoints;
        otherTx += sorted[i].transactionCount;
      }
      slices.add(
        _DonutSlice(
          label: 'analysis.other_categories'.tr(),
          amountMinor: otherAmount,
          prevAmountMinor: otherPrev,
          shareBasisPoints: otherBp,
          transactionCount: otherTx,
          color: palette.textTertiary,
        ),
      );
    }

    return slices;
  }

  void _handleTap(Offset localPosition, List<_DonutSlice> slices, int totalMinor) {
    if (slices.isEmpty || totalMinor <= 0) return;
    const center = Offset(_ringSize / 2, _ringSize / 2);
    final dx = localPosition.dx - center.dx;
    final dy = localPosition.dy - center.dy;
    final distance = math.sqrt(dx * dx + dy * dy);
    const outerRadius = _ringSize / 2;
    const innerRadius = outerRadius - _strokeWidth - AppSpacing.s12;

    if (distance < innerRadius || distance > outerRadius + AppSpacing.s8) {
      _selectIndex(null);
      return;
    }

    var angle = math.atan2(dy, dx) + (math.pi / 2);
    if (angle < 0) angle += 2 * math.pi;

    var cursor = 0.0;
    for (var i = 0; i < slices.length; i++) {
      final sweep = (slices[i].amountMinor / totalMinor) * 2 * math.pi;
      if (angle >= cursor && angle <= cursor + sweep) {
        _selectIndex(_currentSelectedIndex == i ? null : i);
        return;
      }
      cursor += sweep;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final slices = _buildSlices(palette);
    final totalMinor = slices.fold<int>(0, (acc, s) => acc + s.amountMinor);
    final totalTx = slices.fold<int>(0, (acc, s) => acc + s.transactionCount);

    return ValueListenableBuilder<({int version, int? index})>(
      valueListenable: _selection,
      builder: (context, selection, _) {
        final selectedIndex = selection.version == _dataVersion ? selection.index : null;
        final selected = (selectedIndex != null && selectedIndex < slices.length)
            ? slices[selectedIndex]
            : null;

        final centerAmount = widget.obscured
            ? '••••'
            : MoneyUtils.format(
                selected?.amountMinor ?? totalMinor,
                currencyCode: widget.currencyCode,
                currencySymbol: widget.currencySymbol,
                decimalPlaces: widget.decimalPlaces,
              );
        final centerTitle = selected?.label ??
            (widget.isExpense ? 'analysis.expense_short'.tr() : 'analysis.income_short'.tr());
        final centerMeta = selected != null
            ? '${(selected.shareBasisPoints / 100).toStringAsFixed(1)}% · ${selected.transactionCount}'
            : '$totalTx';

        return GrainSurface(
          color: palette.surface,
          borderRadius: AppRadius.br16,
          borderSide: BorderSide(
            color: palette.border.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Column(
            children: [
              Center(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (details) => _handleTap(details.localPosition, slices, totalMinor),
                  child: SizedBox(
                    width: _ringSize,
                    height: _ringSize,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        RepaintBoundary(
                          child: CustomPaint(
                            size: const Size.square(_ringSize),
                            painter: _DonutPainter(
                              slices: slices,
                              totalMinor: totalMinor,
                              selectedIndex: selectedIndex,
                              strokeWidth: _strokeWidth,
                              trackColor: palette.raisedSurface,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: _strokeWidth + AppSpacing.s12,
                          ),
                          child: AnimatedSwitcher(
                            duration: AppMotion.durationFor(context, AppMotion.quick),
                            child: Column(
                              key: ValueKey<String>(
                                '${selectedIndex ?? -1}-${widget.obscured}-${selected?.amountMinor ?? totalMinor}',
                              ),
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  centerTitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style:
                                      textTheme.labelSmall?.copyWith(color: palette.textSecondary),
                                ),
                                const SizedBox(height: AppSpacing.s2),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    centerAmount,
                                    maxLines: 1,
                                    style: AppTextTheme.tabular(
                                      (textTheme.titleLarge ?? const TextStyle()).copyWith(
                                        color: palette.textPrimary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.s2),
                                Text(
                                  centerMeta,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextTheme.tabular(
                                    (textTheme.labelSmall ?? const TextStyle()).copyWith(
                                      color: palette.textTertiary,
                                    ),
                                  ),
                                ),
                                if (selected != null &&
                                    AnalysisDeltaBadge.hasBaseline(
                                      selected.amountMinor,
                                      selected.prevAmountMinor,
                                    )) ...[
                                  const SizedBox(height: AppSpacing.s4),
                                  AnalysisDeltaBadge(
                                    currentMinor: selected.amountMinor,
                                    previousMinor: selected.prevAmountMinor,
                                    invertSentiment: widget.isExpense,
                                    obscured: widget.obscured,
                                    compact: true,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s16),
              Wrap(
                spacing: AppSpacing.s8,
                runSpacing: AppSpacing.s8,
                alignment: WrapAlignment.center,
                children: [
                  for (var i = 0; i < slices.length; i++)
                    _LegendPill(
                      slice: slices[i],
                      isSelected: selectedIndex == i,
                      onTap: () => _selectIndex(selectedIndex == i ? null : i),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LegendPill extends StatelessWidget {
  const _LegendPill({
    required this.slice,
    required this.isSelected,
    required this.onTap,
  });

  final _DonutSlice slice;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final pct = '${(slice.shareBasisPoints / 100).toStringAsFixed(0)}%';

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${slice.label}, $pct',
      child: Material(
        color: isSelected ? slice.color.withValues(alpha: 0.16) : palette.raisedSurface,
        borderRadius: AppRadius.brStadium,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.brStadium,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s12,
                vertical: AppSpacing.s8,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppSpacing.s8,
                    height: AppSpacing.s8,
                    decoration: ShapeDecoration(
                      color: slice.color,
                      shape: const OvalBorder(),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s6),
                  Flexible(
                    child: Text(
                      slice.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: (textTheme.labelSmall ?? const TextStyle()).copyWith(
                        color: isSelected ? palette.textPrimary : palette.textSecondary,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s4),
                  Text(
                    pct,
                    style: AppTextTheme.tabular(
                      (textTheme.labelSmall ?? const TextStyle()).copyWith(
                        color: palette.textTertiary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DonutSlice {
  const _DonutSlice({
    required this.label,
    required this.amountMinor,
    required this.prevAmountMinor,
    required this.shareBasisPoints,
    required this.transactionCount,
    required this.color,
  });

  final String label;
  final int amountMinor;
  final int prevAmountMinor;
  final int shareBasisPoints;
  final int transactionCount;
  final Color color;
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({
    required this.slices,
    required this.totalMinor,
    required this.selectedIndex,
    required this.strokeWidth,
    required this.trackColor,
  });

  final List<_DonutSlice> slices;
  final int totalMinor;
  final int? selectedIndex;
  final double strokeWidth;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    if (slices.isEmpty || totalMinor <= 0) return;

    const gapAngle = 0.035;
    var startAngle = -math.pi / 2;

    for (var i = 0; i < slices.length; i++) {
      final slice = slices[i];
      final fullSweep = (slice.amountMinor / totalMinor) * 2 * math.pi;
      final sweep = slices.length > 1 ? math.max(0.02, fullSweep - gapAngle) : fullSweep;
      final isSelected = selectedIndex == i;
      final dimmed = selectedIndex != null && !isSelected;

      final paint = Paint()
        ..color = dimmed ? slice.color.withValues(alpha: 0.35) : slice.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = isSelected ? strokeWidth + 4.0 : strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(rect, startAngle + (slices.length > 1 ? gapAngle / 2 : 0), sweep, false, paint);
      startAngle += fullSweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.slices != slices ||
        oldDelegate.totalMinor != totalMinor ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.trackColor != trackColor;
  }
}
