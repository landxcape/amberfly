import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/widgets/flow_bar_painter.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

/// Open-air 6-period paired cashflow bar chart (`Income` + `Expense` side by side)
/// with hairline gridlines, Y-axis scale ticks, a dashed average-expense line,
/// tap-to-inspect monthly net readout, and tap-selected-again to jump period.
class FlowBarChart extends StatefulWidget {
  const FlowBarChart({
    super.key,
    required this.bars,
    this.incomeBars,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.isExpense,
    this.obscured = false,
    this.onBarTap,
  });

  /// Primary bars (expense bars when [incomeBars] is supplied for paired mode).
  final List<FlowBarItem> bars;

  /// Optional paired income series for side-by-side cashflow comparison.
  final List<FlowBarItem>? incomeBars;

  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool isExpense;
  final bool obscured;
  final ValueChanged<FlowBarItem>? onBarTap;

  @visibleForTesting
  static int niceCeiling(int rawMax, int decimalPlaces) =>
      flowBarNiceCeiling(rawMax, decimalPlaces);

  @override
  State<FlowBarChart> createState() => _FlowBarChartState();
}

class _FlowBarChartState extends State<FlowBarChart> {
  static const double _axisWidth = 42.0;
  static const double _chartTopPad = 10.0;

  int _dataVersion = 0;
  final ValueNotifier<({int version, int? index})> _selection =
      ValueNotifier<({int version, int? index})>((version: 0, index: null));

  bool get _isPaired =>
      widget.incomeBars != null && widget.incomeBars!.length == widget.bars.length;

  @override
  void didUpdateWidget(covariant FlowBarChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.bars != widget.bars ||
        oldWidget.incomeBars != widget.incomeBars ||
        oldWidget.isExpense != widget.isExpense) {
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

  int _activeIndexFor(int? selectedIndex) {
    if (selectedIndex != null && selectedIndex < widget.bars.length) {
      return selectedIndex;
    }
    final currentIdx = widget.bars.indexWhere((b) => b.isCurrent);
    return currentIdx >= 0 ? currentIdx : (widget.bars.length - 1);
  }

  void _onSlotTap(int index) {
    if (index < 0 || index >= widget.bars.length) return;
    if (_currentSelectedIndex == index) {
      widget.onBarTap?.call(widget.bars[index]);
      return;
    }
    _selection.value = (version: _dataVersion, index: index);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final expBars = widget.bars;
    final incBars = _isPaired ? widget.incomeBars! : null;

    final hasAnyValue = expBars.any((b) => b.amountMinor > 0) ||
        (incBars?.any((b) => b.amountMinor > 0) ?? false);

    if (expBars.isEmpty || !hasAnyValue) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
        child: EmptyStateView(
          icon: Icons.bar_chart_rounded,
          title: 'analysis.empty_title'.tr(),
          message: 'analysis.empty_message'.tr(),
        ),
      );
    }

    var rawMax = 0;
    var primarySum = 0;
    var nonZeroCount = 0;
    for (var i = 0; i < expBars.length; i++) {
      final v = expBars[i].amountMinor;
      if (v > rawMax) rawMax = v;
      if (v > 0) {
        primarySum += v;
        nonZeroCount++;
      }
      if (incBars != null && incBars[i].amountMinor > rawMax) {
        rawMax = incBars[i].amountMinor;
      }
    }
    final maxMinor = FlowBarChart.niceCeiling(rawMax, widget.decimalPlaces);
    final avgMinor = nonZeroCount > 0 ? primarySum ~/ nonZeroCount : 0;

    String fmt(int minor) => widget.obscured
        ? '••••'
        : MoneyUtils.format(
            minor,
            currencyCode: widget.currencyCode,
            currencySymbol: widget.currencySymbol,
            decimalPlaces: widget.decimalPlaces,
          );

    String fmtShort(int minor) =>
        widget.obscured ? '••' : flowBarCompactAmount(minor, widget.decimalPlaces);

    final primaryColor = widget.isExpense ? palette.expenseText : palette.incomeText;
    final tickStyle = AppTextTheme.tabular(
      (textTheme.labelSmall ?? const TextStyle()).copyWith(color: palette.textTertiary),
    );

    return ValueListenableBuilder<({int version, int? index})>(
      valueListenable: _selection,
      builder: (context, selection, _) {
        final selectedIndex = selection.version == _dataVersion ? selection.index : null;
        final activeIdx = _activeIndexFor(selectedIndex);
        final activePrimary = expBars[activeIdx];
        final activeIncome = incBars?[activeIdx];

        final netMinor =
            activeIncome != null ? activeIncome.amountMinor - activePrimary.amountMinor : null;
        final netColor = netMinor == null
            ? palette.textSecondary
            : (netMinor > 0
                ? palette.incomeText
                : (netMinor < 0 ? palette.expenseText : palette.textSecondary));
        final netBg = netMinor == null
            ? palette.raisedSurface
            : (netMinor > 0
                ? palette.incomeBg
                : (netMinor < 0 ? palette.expenseBg : palette.raisedSurface));

        return GrainSurface(
          color: palette.surface,
          borderRadius: AppRadius.br16,
          borderSide: BorderSide(
            color: palette.border.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s16,
            AppSpacing.s16,
            AppSpacing.s16,
            AppSpacing.s12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          activePrimary.label,
                          style: textTheme.titleMedium?.copyWith(
                            color: palette.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (selectedIndex != null && widget.onBarTap != null) ...[
                          const SizedBox(width: AppSpacing.s4),
                          InkWell(
                            onTap: () => widget.onBarTap?.call(activePrimary),
                            borderRadius: AppRadius.brStadium,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.s6,
                                vertical: AppSpacing.s2,
                              ),
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                size: AppSpacing.iconXs,
                                color: palette.accentText,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (netMinor != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s8,
                        vertical: AppSpacing.s4,
                      ),
                      decoration: ShapeDecoration(color: netBg, shape: const StadiumBorder()),
                      child: Text(
                        widget.obscured
                            ? '••••'
                            : '${netMinor > 0 ? '+' : (netMinor < 0 ? '−' : '')}${MoneyUtils.format(
                                netMinor.abs(),
                                currencyCode: widget.currencyCode,
                                currencySymbol: widget.currencySymbol,
                                decimalPlaces: widget.decimalPlaces,
                              )}',
                        style: AppTextTheme.tabular(
                          (textTheme.labelSmall ?? const TextStyle()).copyWith(
                            color: netColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    )
                  else
                    Text(
                      fmt(activePrimary.amountMinor),
                      style: AppTextTheme.tabular(
                        (textTheme.labelLarge ?? const TextStyle()).copyWith(
                          color: primaryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              if (_isPaired) ...[
                const SizedBox(height: AppSpacing.s8),
                Wrap(
                  spacing: AppSpacing.s16,
                  runSpacing: AppSpacing.s4,
                  children: [
                    FlowBarLegendItem(
                      color: palette.income,
                      label: 'analysis.income_short'.tr(),
                      value: fmt(activeIncome!.amountMinor),
                    ),
                    FlowBarLegendItem(
                      color: palette.expense,
                      label: 'analysis.expense_short'.tr(),
                      value: fmt(activePrimary.amountMinor),
                    ),
                    if (avgMinor > 0 && !widget.obscured)
                      FlowBarLegendItem(
                        color: palette.accent,
                        label: 'analysis.avg_short'.tr(),
                        value: fmtShort(avgMinor),
                        isLine: true,
                      ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.s16),
              SizedBox(
                height: 176,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final plotWidth =
                        (constraints.maxWidth - _axisWidth).clamp(1.0, double.infinity);

                    return Row(
                      children: [
                        SizedBox(
                          width: _axisWidth,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: _chartTopPad - 6,
                              right: AppSpacing.s6,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(fmtShort(maxMinor), maxLines: 1, style: tickStyle),
                                Text(fmtShort(maxMinor ~/ 2), maxLines: 1, style: tickStyle),
                                Text(widget.obscured ? '•' : '0', style: tickStyle),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTapUp: (details) {
                              final idx =
                                  ((details.localPosition.dx / plotWidth) * expBars.length)
                                      .floor()
                                      .clamp(0, expBars.length - 1);
                              _onSlotTap(idx);
                            },
                            child: RepaintBoundary(
                              child: CustomPaint(
                                size: Size(plotWidth, 176),
                                painter: PairedCashflowPainter(
                                  expenseBars: expBars,
                                  incomeBars: incBars,
                                  maxMinor: maxMinor,
                                  avgMinor: avgMinor,
                                  activeIndex: activeIdx,
                                  topPad: _chartTopPad,
                                  expenseColor: palette.expense,
                                  incomeColor: palette.income,
                                  gridColor: palette.border,
                                  highlightColor: palette.raisedSurface,
                                  avgLineColor: palette.accent.withValues(alpha: 0.72),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.s4),
              Padding(
                padding: const EdgeInsets.only(left: _axisWidth),
                child: Row(
                  children: [
                    for (var i = 0; i < expBars.length; i++)
                      Expanded(
                        child: Semantics(
                          button: true,
                          selected: i == activeIdx,
                          label: incBars != null
                              ? '${expBars[i].label}, ${'analysis.income_short'.tr()} ${fmt(incBars[i].amountMinor)}, ${'analysis.expense_short'.tr()} ${fmt(expBars[i].amountMinor)}'
                              : '${expBars[i].label}, ${fmt(expBars[i].amountMinor)}',
                          child: InkWell(
                            onTap: () => _onSlotTap(i),
                            borderRadius: AppRadius.br12,
                            child: ConstrainedBox(
                              constraints:
                                  const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    expBars[i].label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: (textTheme.labelSmall ?? const TextStyle()).copyWith(
                                      color: i == activeIdx
                                          ? palette.textPrimary
                                          : palette.textSecondary,
                                      fontWeight:
                                          i == activeIdx ? FontWeight.w700 : FontWeight.w500,
                                    ),
                                  ),
                                  if (i == activeIdx) ...[
                                    const SizedBox(height: AppSpacing.s4),
                                    Container(
                                      width: AppSpacing.s4,
                                      height: AppSpacing.s4,
                                      decoration: ShapeDecoration(
                                        color: palette.accent,
                                        shape: const OvalBorder(),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
