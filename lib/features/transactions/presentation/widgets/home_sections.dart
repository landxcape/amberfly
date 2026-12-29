import 'dart:async';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/presentation/widgets/period_header_bar.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/smooth_switcher.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class RecordsContent extends StatefulWidget {
  const RecordsContent({
    super.key,
    required this.summary,
    required this.period,
    required this.loadedPeriod,
    required this.swapDirection,
    required this.periodExpenseMinor,
    required this.periodIncomeMinor,
    required this.carryOverMinor,
    required this.showTotal,
    required this.carryOver,
    required this.hideBalances,
    required this.transactions,
    required this.hasMore,
    required this.isLoadingMore,
    required this.onPreviousPeriod,
    required this.onNextPeriod,
    required this.onPeriodTap,
    required this.onJumpToCurrent,
    required this.onOpenDisplayOptions,
    required this.onRefresh,
    required this.onRowTap,
    required this.onLoadMore,
    this.header,
    required this.onAddTransaction,
  });

  final Widget? header;

  final LedgerSummary? summary;
  final PeriodRange period;
  final PeriodRange loadedPeriod;
  final int swapDirection;
  final int periodExpenseMinor;
  final int periodIncomeMinor;
  final int carryOverMinor;
  final bool showTotal;
  final bool carryOver;
  final bool hideBalances;
  final List<TransactionEntity> transactions;
  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback onPreviousPeriod;
  final VoidCallback onNextPeriod;
  final VoidCallback onPeriodTap;
  final VoidCallback onJumpToCurrent;
  final VoidCallback onOpenDisplayOptions;
  final Future<void> Function() onRefresh;
  final ValueChanged<TransactionEntity> onRowTap;
  final VoidCallback onLoadMore;
  final VoidCallback onAddTransaction;

  @override
  State<RecordsContent> createState() => _RecordsContentState();
}

class _RecordsContentState extends State<RecordsContent> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _periodBarHeight = ValueNotifier<double>(128.0);
  final ValueNotifier<DateTime?> _activeDay = ValueNotifier<DateTime?>(null);
  final ValueNotifier<bool> _showDatePill = ValueNotifier<bool>(false);
  final GlobalKey _periodBarKey = GlobalKey();
  Timer? _hideDatePillTimer;
  double? _requestedLoadMoreExtent;
  List<({DateTime day, List<TransactionEntity> items})> _groups = const [];

  static const double _headerHeight =
      AppSpacing.floatingHeaderHeight + AppSpacing.floatingHeaderTopMargin;
  static const double _groupGap = AppSpacing.s16;
  static const double _estimatedRowHeight = 66.0;
  static const double _loadMoreThreshold = 280.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measurePeriodBar());
  }

  @override
  void didUpdateWidget(covariant RecordsContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.transactions.length != widget.transactions.length ||
        !widget.hasMore ||
        oldWidget.period != widget.period) {
      _requestedLoadMoreExtent = null;
    }
    if (oldWidget.carryOver != widget.carryOver ||
        oldWidget.showTotal != widget.showTotal ||
        oldWidget.period != widget.period) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _measurePeriodBar());
    }
  }

  void _onScroll() {
    final position = _scrollController.position;
    final offset = position.pixels;

    if (widget.hasMore &&
        !widget.isLoadingMore &&
        position.hasContentDimensions &&
        position.maxScrollExtent - position.pixels <= _loadMoreThreshold &&
        _requestedLoadMoreExtent != position.maxScrollExtent) {
      _requestedLoadMoreExtent = position.maxScrollExtent;
      widget.onLoadMore();
    }

    final headerHeight = widget.header != null ? _headerHeight : 0.0;
    final listY = offset - headerHeight;
    if (listY <= AppSpacing.s8 || _groups.isEmpty) {
      _hideDatePillTimer?.cancel();
      _showDatePill.value = false;
      return;
    }
    final active = _resolveDayAt(listY);
    if (active != null && active != _activeDay.value) {
      _activeDay.value = active;
    }
    _showDatePill.value = true;
    _hideDatePillTimer?.cancel();
    _hideDatePillTimer = Timer(
      const Duration(milliseconds: 1400),
      () => _showDatePill.value = false,
    );
  }

  // shortcut: fixed ~66dp row height estimate; switch to measured offsets if multi-line rows are added.
  DateTime? _resolveDayAt(double listY) {
    var cursor = 0.0;
    for (var g = 0; g < _groups.length; g++) {
      final count = _groups[g].items.length;
      final groupHeight = _DayHeaderDelegate._height +
          count * _estimatedRowHeight +
          (count > 1 ? (count - 1) * AppSpacing.hairlineBorder : 0.0) +
          (g < _groups.length - 1 ? _groupGap : 0.0);
      if (cursor + groupHeight > listY) {
        return _groups[g].day;
      }
      cursor += groupHeight;
    }
    return _groups.last.day;
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    _hideDatePillTimer?.cancel();
    _showDatePill.value = false;
    final duration = AppMotion.durationFor(context, AppMotion.standard);
    if (duration == Duration.zero) {
      _scrollController.jumpTo(0);
    } else {
      _scrollController.animateTo(
        0,
        duration: duration,
        curve: AppMotion.curve,
      );
    }
  }

  void _measurePeriodBar() {
    final box = _periodBarKey.currentContext?.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      final h = box.size.height;
      if ((h - _periodBarHeight.value).abs() > 0.5) {
        _periodBarHeight.value = h;
      }
    }
  }

  @override
  void dispose() {
    _hideDatePillTimer?.cancel();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _periodBarHeight.dispose();
    _activeDay.dispose();
    _showDatePill.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final topInset = MediaQuery.paddingOf(context).top;
    final s = widget.summary ??
        const LedgerSummary(
          currencyCode: 'USD',
          currencySymbol: r'$',
        );
    final groups = _groupByDay(widget.transactions);
    _groups = groups;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final periodBar = Padding(
      key: _periodBarKey,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s8,
        AppSpacing.screenHorizontal,
        AppSpacing.s4,
      ),
      child: PeriodHeaderBar(
        period: widget.period,
        expenseMinor: widget.periodExpenseMinor,
        incomeMinor: widget.periodIncomeMinor,
        carryOverMinor: widget.carryOverMinor,
        currencyCode: s.currencyCode,
        currencySymbol: s.currencySymbol,
        decimalPlaces: s.decimalPlaces,
        showTotal: widget.showTotal,
        carryOver: widget.carryOver,
        obscured: widget.hideBalances,
        onPrevious: widget.onPreviousPeriod,
        onNext: widget.onNextPeriod,
        onPeriodTap: widget.onPeriodTap,
        onJumpToCurrent: widget.onJumpToCurrent,
      ),
    );

    final dayPill = Align(
      alignment: Alignment.topCenter,
      child: ValueListenableBuilder<bool>(
        valueListenable: _showDatePill,
        builder: (context, visible, _) {
          final duration = AppMotion.durationFor(
            context,
            visible ? AppMotion.standard : AppMotion.exit,
          );
          final curve =
              visible ? AppMotion.enterCurve : AppMotion.exitCurve;
          return IgnorePointer(
            ignoring: !visible,
            child: AnimatedOpacity(
              opacity: visible ? 1.0 : 0.0,
              duration: duration,
              curve: curve,
              child: AnimatedSlide(
                offset: visible ? Offset.zero : const Offset(0, -0.6),
                duration: duration,
                curve: curve,
                child: AnimatedScale(
                  scale: visible ? 1.0 : 0.92,
                  duration: duration,
                  curve: curve,
                  child: ValueListenableBuilder<DateTime?>(
                    valueListenable: _activeDay,
                    builder: (_, day, _) {
                      if (day == null) return const SizedBox.shrink();
                      return Semantics(
                        button: true,
                        label: PeriodRange.formatDayHeader(day),
                        child: GestureDetector(
                          onTap: _scrollToTop,
                          child: GrainSurface(
                            borderRadius: AppRadius.br12,
                            color: palette.bg.withValues(
                              alpha: isDark ? 0.88 : 0.92,
                            ),
                            borderSide: BorderSide(
                              color: palette.border.withValues(alpha: 0.45),
                              width: AppSpacing.hairlineBorder,
                            ),
                            grainStrength: isDark ? 0.045 : 0.036,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.s12,
                              vertical: AppSpacing.s6,
                            ),
                            child: SmoothSwitcher(
                              child: Text(
                                PeriodRange.formatDayHeader(day),
                                key: ValueKey<DateTime>(day),
                                maxLines: 1,
                                style: textTheme.labelMedium?.copyWith(
                                  color: palette.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );

    return AmberflyRefreshHost(
      onRefresh: widget.onRefresh,
      topInset: topInset,
      child: Stack(
      children: [
        CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            if (topInset > 0)
              SliverPersistentHeader(
                pinned: true,
                delegate: _TopInsetSpacerDelegate(topInset),
              ),
            if (widget.header != null)
              SliverToBoxAdapter(child: widget.header!),
            ValueListenableBuilder<double>(
              valueListenable: _periodBarHeight,
              builder: (_, barHeight, _) => SliverPersistentHeader(
                pinned: true,
                delegate: _PinnedPeriodBarDelegate(
                  height: barHeight,
                  // Unconstrained measurement so toggling carryOver/showTotal never overflows before _measurePeriodBar updates.
                  child: OverflowBox(
                    minHeight: 0,
                    maxHeight: double.infinity,
                    alignment: Alignment.topCenter,
                    child: periodBar,
                  ),
                ),
              ),
            ),
              if (groups.isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    AppSpacing.s8,
                    AppSpacing.screenHorizontal,
                    AppSpacing.s0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: GrainSurface(
                      padding: const EdgeInsets.all(AppSpacing.s20),
                      color: palette.surface,
                      borderRadius: AppRadius.br16,
                      borderSide: BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                      grainStrength: isDark ? 0.04 : 0.03,
                      child: EmptyStateView(
                        icon: Icons.receipt_long_outlined,
                        title: 'transactions.empty_title'.tr(),
                        message: 'transactions.empty_message'.tr(),
                        actionLabel: 'nav.quick_add'.tr(),
                        onAction: widget.onAddTransaction,
                      ),
                    ),
                  ),
                )
              else
                for (var g = 0; g < groups.length; g++)
                  SliverPadding(
                    padding: EdgeInsets.only(
                      bottom: g < groups.length - 1 ? _groupGap : AppSpacing.s0,
                    ),
                    sliver: SliverMainAxisGroup(
                      slivers: [
                        SliverPersistentHeader(
                          pinned: false,
                          delegate: _DayHeaderDelegate(
                            day: groups[g].day,
                            dailyNetMinor: _computeDailyNet(groups[g].items),
                            currencyCode: s.currencyCode,
                            currencySymbol: s.currencySymbol,
                            decimalPlaces: s.decimalPlaces,
                            obscured: widget.hideBalances,
                            palette: palette,
                            textTheme: textTheme,
                          ),
                        ),
                        SliverList.builder(
                          itemCount: groups[g].items.length,
                          itemBuilder: (context, i) {
                            final item = groups[g].items[i];
                            final isLast = i == groups[g].items.length - 1;
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _CategoryFirstRow(
                                  tx: item,
                                  obscured: widget.hideBalances,
                                  onTap: () => widget.onRowTap(item),
                                ),
                                if (!isLast)
                                  Divider(
                                    height: AppSpacing.hairlineBorder,
                                    thickness: AppSpacing.hairlineBorder,
                                    indent: AppSpacing.screenHorizontal +
                                        AppSpacing.s40 +
                                        AppSpacing.s12,
                                    endIndent: AppSpacing.screenHorizontal,
                                    color:
                                        palette.border.withValues(alpha: 0.45),
                                  ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
              if (widget.hasMore)
                SliverPadding(
                  padding: const EdgeInsets.only(top: AppSpacing.s16),
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: AppSpacing.minTouchTarget,
                      child: Center(
                        child: widget.isLoadingMore
                            ? const SizedBox(
                                width: AppSpacing.iconSm,
                                height: AppSpacing.iconSm,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
              const SliverPadding(
                padding: EdgeInsets.only(
                  bottom: AppSpacing.floatingDockClearance,
                ),
              ),
            ],
        ),
        ValueListenableBuilder<double>(
          valueListenable: _periodBarHeight,
          builder: (_, barHeight, _) => Positioned(
            top: topInset + barHeight + AppSpacing.s4,
            left: 0,
            right: 0,
            child: dayPill,
          ),
        ),
        if (topInset > 0)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: topInset + AppSpacing.s20,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: ShapeDecoration(
                  shape: const Border(),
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
          ),
      ],
    ),
    );
  }

  int _computeDailyNet(List<TransactionEntity> items) {
    var dailyNet = 0;
    for (final tx in items) {
      final amt = (tx.pcAmountMinor ?? tx.amountMinor).abs();
      if (tx.type == TransactionTypes.deposit) {
        dailyNet += amt;
      } else if (tx.type == TransactionTypes.withdrawal) {
        dailyNet -= amt;
      }
    }
    return dailyNet;
  }

  List<({DateTime day, List<TransactionEntity> items})> _groupByDay(
    List<TransactionEntity> items,
  ) {
    final result = <({DateTime day, List<TransactionEntity> items})>[];
    for (final tx in items) {
      final day = DateTime(tx.date.year, tx.date.month, tx.date.day);
      if (result.isEmpty || result.last.day != day) {
        result.add((day: day, items: <TransactionEntity>[tx]));
      } else {
        result.last.items.add(tx);
      }
    }
    return result;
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

class _PinnedPeriodBarDelegate extends SliverPersistentHeaderDelegate {
  const _PinnedPeriodBarDelegate({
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
      child;

  @override
  bool shouldRebuild(covariant _PinnedPeriodBarDelegate oldDelegate) =>
      oldDelegate.height != height || oldDelegate.child != child;
}

class _DayHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _DayHeaderDelegate({
    required this.day,
    required this.dailyNetMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    required this.palette,
    required this.textTheme,
  });

  static const double _height = AppSpacing.s40 + AppSpacing.s4;

  final DateTime day;
  final int dailyNetMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      height: _height,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s12,
        AppSpacing.screenHorizontal,
        AppSpacing.s6,
      ),
      alignment: Alignment.bottomCenter,
      child: Row(
        children: [
          Expanded(
            child: Text(
              PeriodRange.formatDayHeader(day),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelLarge?.copyWith(
                color: palette.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s8),
          AmountText(
            amountMinor: dailyNetMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
            showSign: true,
            obscured: obscured,
            style: textTheme.labelMedium?.copyWith(
              color: palette.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _DayHeaderDelegate oldDelegate) {
    return day != oldDelegate.day ||
        dailyNetMinor != oldDelegate.dailyNetMinor ||
        currencyCode != oldDelegate.currencyCode ||
        currencySymbol != oldDelegate.currencySymbol ||
        decimalPlaces != oldDelegate.decimalPlaces ||
        obscured != oldDelegate.obscured ||
        palette != oldDelegate.palette ||
        textTheme != oldDelegate.textTheme;
  }
}

class _CategoryFirstRow extends StatelessWidget {
  const _CategoryFirstRow({
    required this.tx,
    required this.obscured,
    required this.onTap,
  });

  final TransactionEntity tx;
  final bool obscured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final isTransfer = tx.type == TransactionTypes.transfer;
    final title = isTransfer
        ? 'transactions.transfer_label'.tr()
        : ((tx.categoryName != null && tx.categoryName!.trim().isNotEmpty)
            ? tx.categoryName!.trim()
            : (tx.description.trim().isNotEmpty
                ? tx.description.trim()
                : 'common.uncategorized'.tr()));

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconInfo = isTransfer ? null : CategoryIconMap.resolve(title, palette);
    final badgeBg = isTransfer
        ? palette.transferBg
        : iconInfo!.color.withValues(alpha: isDark ? 0.16 : 0.14);
    final badgeFg = isTransfer
        ? palette.transferText
        : AppColors.ensureContrast(
            iconInfo!.color,
            Color.alphaBlend(badgeBg, palette.bg),
            lighten: isDark,
          );
    final badgeIcon = isTransfer ? Icons.swap_horiz_rounded : iconInfo!.icon;

    final subtitle = _buildSubtitle(tx, title, isTransfer: isTransfer);
    final isPending = tx.syncState == SyncStates.pendingCreate ||
        tx.syncState == SyncStates.pendingUpdate ||
        tx.syncState == SyncStates.pendingDelete;
    final isFailed = tx.syncState == SyncStates.failed;

    return Semantics(
      button: true,
      label: title,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(
            minHeight: AppSpacing.minTouchTarget,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal,
            vertical: AppSpacing.s12,
          ),
          child: Row(
            children: [
              Container(
                width: AppSpacing.s40,
                height: AppSpacing.s40,
                decoration: ShapeDecoration(
                  color: badgeBg,
                  shape: const RoundedSuperellipseBorder(
                    borderRadius: AppRadius.br12,
                  ),
                ),
                child: Icon(
                  badgeIcon,
                  size: AppSpacing.iconSm,
                  color: badgeFg,
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleMedium?.copyWith(
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                        if (isPending || isFailed) ...[
                          const SizedBox(width: AppSpacing.s6),
                          Icon(
                            isFailed
                                ? Icons.error_outline_rounded
                                : Icons.cloud_off_rounded,
                            size: AppSpacing.iconXs,
                            color: isFailed ? palette.expenseText : palette.pendingText,
                          ),
                        ],
                      ],
                    ),
                    if (subtitle.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              AmountText(
                amountMinor: tx.amountMinor,
                currencyCode: tx.currencyCode,
                currencySymbol: tx.currencySymbol,
                decimalPlaces: tx.currencyDecimalPlaces,
                transactionType: tx.type,
                obscured: obscured,
                useSemanticColor: true,
                style: textTheme.labelLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _buildSubtitle(
    TransactionEntity tx,
    String title, {
    required bool isTransfer,
  }) {
    final accountPart = isTransfer
        ? '${tx.sourceName ?? '—'} → ${tx.destinationName ?? '—'}'
        : (tx.type == TransactionTypes.deposit
            ? (tx.destinationName ?? tx.sourceName)
            : (tx.sourceName ?? tx.destinationName));

    final noteText = (tx.notes != null && tx.notes!.trim().isNotEmpty)
        ? tx.notes!.trim()
        : (!isTransfer &&
                tx.description.trim().isNotEmpty &&
                tx.description.trim() != title
            ? tx.description.trim()
            : null);

    final parts = <String>[
      if (accountPart != null && accountPart.isNotEmpty) accountPart,
      if (noteText != null) '"$noteText"',
    ];
    return parts.join(' · ');
  }
}
