import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/analysis/data/data_sources/local_data_sources/analysis_local_data_source.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_bloc.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_event.dart';
import 'package:amberfly/features/analysis/presentation/bloc/analysis_state.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_insights_strip.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_kpi_row.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_period_header.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_section_content.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_summary_card.dart';
import 'package:amberfly/features/analysis/presentation/widgets/analysis_view_mode_switcher.dart';
import 'package:amberfly/features/analysis/presentation/widgets/net_worth_sparkline.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:amberfly/shared/widgets/sync_refresh_listener.dart';
import 'package:amberfly/shared/widgets/sync_refresh_scope.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key, this.syncStatusPill});

  final Widget? syncStatusPill;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AnalysisBloc>(
      create: (_) => sl<AnalysisBloc>()..add(const AnalysisEvent.started()),
      child: _AnalysisView(syncStatusPill: syncStatusPill),
    );
  }
}

class _AnalysisView extends StatelessWidget {
  const _AnalysisView({this.syncStatusPill});

  final Widget? syncStatusPill;

  static const List<PeriodMode> _modes = <PeriodMode>[
    PeriodMode.daily,
    PeriodMode.weekly,
    PeriodMode.monthly,
    PeriodMode.threeMonths,
    PeriodMode.sixMonths,
    PeriodMode.yearly,
    PeriodMode.ytd,
  ];

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final obscured = PrivacyPreferencesScope.isHiddenOf(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final header = ScrollingPageHeader(
      title: 'nav.analysis_tab'.tr(),
      syncStatusPill: syncStatusPill,
    );

    return SyncRefreshListener(
      onSynced: () => context.read<AnalysisBloc>().add(const AnalysisEvent.refreshed()),
      child: Scaffold(
        extendBody: true,
        backgroundColor: palette.bg,
        body: BlocBuilder<AnalysisBloc, AnalysisState>(
          buildWhen: (previous, current) {
            if (previous is AnalysisLoaded && current is AnalysisLoaded) {
              return previous.snapshot != current.snapshot || previous.range != current.range;
            }
            return previous != current;
          },
          builder: (context, state) {
            return switch (state) {
              AnalysisInitial() || AnalysisLoading() => SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      header,
                      Expanded(
                        child: DelayedLoadingView(
                          semanticLabel: 'common.loading'.tr(),
                        ),
                      ),
                    ],
                  ),
                ),
              AnalysisError(:final error) => SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      header,
                      Expanded(
                        child: ErrorStateView(
                          title: 'common.error_title'.tr(),
                          message: error.displayMessage,
                          retryLabel: 'common.retry'.tr(),
                          onRetry: () =>
                              context.read<AnalysisBloc>().add(const AnalysisEvent.started()),
                        ),
                      ),
                    ],
                  ),
                ),
              AnalysisLoaded(:final snapshot, :final range) => _LoadedBody(
                  header: header,
                  topInset: topInset,
                  snapshot: snapshot,
                  range: range,
                  obscured: obscured,
                  modes: _modes,
                  onShiftPeriod: (d) =>
                      context.read<AnalysisBloc>().add(AnalysisEvent.periodShifted(d)),
                  onSelectPeriod: (d) =>
                      context.read<AnalysisBloc>().add(AnalysisEvent.periodSelected(d)),
                  onModeChanged: (m) =>
                      context.read<AnalysisBloc>().add(AnalysisEvent.modeChanged(m)),
                  onViewChanged: (v) =>
                      context.read<AnalysisBloc>().add(AnalysisEvent.viewChanged(v)),
                  onCategoryTap: (item) => context.push(
                    RouteConstants.searchPath(
                      categoryId: item.id == AnalysisLocalDataSourceImpl.uncategorizedId
                          ? null
                          : item.id,
                      startDate: range.start,
                      endDate: range.endExclusive,
                    ),
                  ),
                  onBudgetTap: (id) => context.push(
                    RouteConstants.searchPath(
                      budgetId: id,
                      startDate: range.start,
                      endDate: range.endExclusive,
                    ),
                  ),
                  onTagTap: (tag) => context.push(
                    RouteConstants.searchPath(
                      tag: tag,
                      startDate: range.start,
                      endDate: range.endExclusive,
                    ),
                  ),
                  onUnbudgetedTap: () => context.push(
                    RouteConstants.searchPath(
                      unbudgetedOnly: true,
                      startDate: range.start,
                      endDate: range.endExclusive,
                    ),
                  ),
                  onRefresh: () async {
                    SyncRefreshScope.requestSyncOf(context);
                    final bloc = context.read<AnalysisBloc>();
                    final done = bloc.stream
                        .firstWhere((s) => s is! AnalysisLoaded || !s.isRefreshing)
                        .timeout(
                          const Duration(seconds: 5),
                          onTimeout: () => bloc.state,
                        );
                    bloc.add(const AnalysisEvent.refreshed());
                    await done;
                  },
                ),
            };
          },
        ),
      ),
    );
  }
}

class _LoadedBody extends StatelessWidget {
  const _LoadedBody({
    required this.header,
    required this.topInset,
    required this.snapshot,
    required this.range,
    required this.obscured,
    required this.modes,
    required this.onShiftPeriod,
    required this.onSelectPeriod,
    required this.onModeChanged,
    required this.onViewChanged,
    required this.onCategoryTap,
    required this.onBudgetTap,
    required this.onTagTap,
    required this.onUnbudgetedTap,
    required this.onRefresh,
  });

  final Widget header;
  final double topInset;
  final AnalysisSnapshot snapshot;
  final PeriodRange range;
  final bool obscured;
  final List<PeriodMode> modes;
  final ValueChanged<int> onShiftPeriod;
  final ValueChanged<DateTime> onSelectPeriod;
  final ValueChanged<PeriodMode> onModeChanged;
  final ValueChanged<AnalysisViewMode> onViewChanged;
  final ValueChanged<CategoryBreakdownItem> onCategoryTap;
  final ValueChanged<String> onBudgetTap;
  final ValueChanged<String> onTagTap;
  final VoidCallback onUnbudgetedTap;
  final Future<void> Function() onRefresh;

  static const double _pinnedHeaderHeight = 64.0;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AmberflyRefreshHost(
      onRefresh: onRefresh,
      topInset: topInset,
      child: Stack(
      children: [
        CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            if (topInset > 0) SliverTopInsetSpacer(topInset),
            SliverToBoxAdapter(child: header),
            SliverPinnedBar(
              height: _pinnedHeaderHeight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenHorizontal,
                  AppSpacing.s8,
                  AppSpacing.screenHorizontal,
                  AppSpacing.s0,
                ),
                child: RefractGlass.chrome(
      color: palette.bg,
                  borderRadius: const BorderRadius.all(Radius.circular(18)),
                  showShadow: false,
                  child: AnalysisPeriodHeader(
                    range: range,
                    modes: modes,
                    onShiftPeriod: onShiftPeriod,
                    onSelectPeriod: onSelectPeriod,
                    onModeChanged: onModeChanged,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.s16,
                AppSpacing.screenHorizontal,
                AppSpacing.floatingDockClearance,
              ),
              sliver: SliverList.list(
                children: [
                  BlocSelector<AnalysisBloc, AnalysisState, String?>(
                    selector: (s) => s is AnalysisLoaded ? s.errorMessage : null,
                    builder: (context, errorMessage) {
                      if (errorMessage == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.s16),
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.s12),
                          decoration: ShapeDecoration(
                            color: palette.expenseBg,
                            shape: RoundedSuperellipseBorder(
                              borderRadius: AppRadius.br12,
                              side: BorderSide(
                                color: palette.expense.withValues(alpha: 0.3),
                                width: AppSpacing.hairlineBorder,
                              ),
                            ),
                          ),
                          child: Text(
                            errorMessage,
                            style: textTheme.bodySmall?.copyWith(color: palette.expenseText),
                          ),
                        ),
                      );
                    },
                  ),
                  AnalysisSummaryCard(snapshot: snapshot, obscured: obscured),
                  const SizedBox(height: AppSpacing.s16),
                  BlocSelector<AnalysisBloc, AnalysisState, AnalysisViewMode>(
                    selector: (s) => s is AnalysisLoaded
                        ? s.viewMode
                        : AnalysisViewMode.expenseOverview,
                    builder: (context, selectedViewMode) {
                      final effective = (!snapshot.hasAnyBudgets &&
                              selectedViewMode == AnalysisViewMode.budgetOverview)
                          ? AnalysisViewMode.expenseOverview
                          : selectedViewMode;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AnalysisViewModeSwitcher(
                            value: effective,
                            hasAnyBudgets: snapshot.hasAnyBudgets,
                            onChanged: onViewChanged,
                          ),
                          const SizedBox(height: AppSpacing.s16),
                          AnalysisSectionContent(
                            mode: effective,
                            snapshot: snapshot,
                            obscured: obscured,
                            onSelectPeriod: onSelectPeriod,
                            onCategoryTap: onCategoryTap,
                            onBudgetTap: onBudgetTap,
                            onTagTap: onTagTap,
                            onUnbudgetedTap: onUnbudgetedTap,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  AnalysisInsightsStrip(
                    snapshot: snapshot,
                    obscured: obscured,
                    onBudgetTap: onBudgetTap,
                    onUnbudgetedTap: onUnbudgetedTap,
                  ),
                  const SizedBox(height: AppSpacing.s16),
                  AnalysisKpiRow(snapshot: snapshot, obscured: obscured),
                  if (snapshot.netWorthSparklineMinor.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.s16),
                    RepaintBoundary(
                      child: NetWorthSparkline(
                        pointsMinor: snapshot.netWorthSparklineMinor,
                        currencyCode: snapshot.currencyCode,
                        currencySymbol: snapshot.currencySymbol,
                        decimalPlaces: snapshot.decimalPlaces,
                        obscured: obscured,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        if (topInset > 0) StatusBarFadeOverlay(topInset: topInset),
      ],
      ),
    );
  }
}
