import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_bloc.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_event.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_state.dart';
import 'package:amberfly/features/accounts/presentation/widgets/account_filter_chips.dart';
import 'package:amberfly/features/accounts/presentation/widgets/account_group_section.dart';
import 'package:amberfly/features/accounts/presentation/widgets/accounts_hero_card.dart';
import 'package:amberfly/features/accounts/presentation/widgets/liability_summary_card.dart';
import 'package:amberfly/features/accounts/presentation/widgets/piggy_banks_card.dart';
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

class AccountsScreen extends StatelessWidget {
  const AccountsScreen({
    super.key,
    this.obscured = false,
  });

  final bool obscured;

  @visibleForTesting
  static const String assetsGroupKey = '__assets__';

  @visibleForTesting
  static const String liabilitiesGroupKey = '__liabilities__';

  @visibleForTesting
  static const String expensesGroupKey = '__expense__';

  @visibleForTesting
  static const String revenueGroupKey = '__revenue__';

  @visibleForTesting
  static const String systemGroupKey = '__system__';

  @visibleForTesting
  static List<(String, List<AccountEntity>)> groupByType(
    List<AccountEntity> accounts,
  ) {
    const order = <String>[
      assetsGroupKey,
      liabilitiesGroupKey,
      expensesGroupKey,
      revenueGroupKey,
      systemGroupKey,
    ];
    final map = <String, List<AccountEntity>>{};
    for (final account in accounts) {
      final String key;
      if (account.type == FireflyAccountTypes.asset ||
          account.type == FireflyAccountTypes.cash) {
        key = assetsGroupKey;
      } else if (account.type == FireflyAccountTypes.liability ||
          account.type == FireflyAccountTypes.liabilities) {
        key = liabilitiesGroupKey;
      } else if (account.type == FireflyAccountTypes.expense) {
        key = expensesGroupKey;
      } else if (account.type == FireflyAccountTypes.revenue) {
        key = revenueGroupKey;
      } else {
        key = systemGroupKey;
      }
      map.putIfAbsent(key, () => <AccountEntity>[]).add(account);
    }
    return [
      for (final key in order)
        if (map.containsKey(key)) (key, map[key]!),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final effectiveObscured =
        obscured || PrivacyPreferencesScope.isHiddenOf(context);
    final header = ScrollingPageHeader(
      title: 'nav.accounts'.tr(),
      actions: [
        IconButton(
          onPressed: () => PrivacyPreferencesScope.toggle(context),
          tooltip: effectiveObscured
              ? 'transactions.show_balances'.tr()
              : 'transactions.hide_balances'.tr(),
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTouchTarget,
            minHeight: AppSpacing.minTouchTarget,
          ),
          icon: Icon(
            effectiveObscured
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            size: AppSpacing.iconSm,
            color: palette.textSecondary,
          ),
        ),
      ],
    );

    return SyncRefreshListener(
      onSynced: () => context
          .read<AccountsBloc>()
          .add(const AccountsEvent.localReloaded()),
      child: Scaffold(
        extendBody: true,
        body: BlocBuilder<AccountsBloc, AccountsState>(
          buildWhen: (previous, current) {
            if (previous is AccountsLoaded && current is AccountsLoaded) {
              return previous.summary != current.summary ||
                  previous.filter != current.filter;
            }
            return previous != current;
          },
          builder: (context, state) {
            return switch (state) {
              AccountsInitial() || AccountsLoading() => SafeArea(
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
              AccountsError(:final error) => SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      header,
                      Expanded(
                        child: ErrorStateView(
                          title: 'common.error_title'.tr(),
                          message: error.displayMessage,
                          retryLabel: 'common.retry'.tr(),
                          onRetry: () => context
                              .read<AccountsBloc>()
                              .add(const AccountsEvent.started()),
                        ),
                      ),
                    ],
                  ),
                ),
              AccountsLoaded(
                :final summary,
                :final filter,
              ) =>
                _LoadedBody(
                  header: header,
                  summary: summary,
                  filter: filter,
                  obscured: effectiveObscured,
                  onRefresh: () async {
                    SyncRefreshScope.requestSyncOf(context);
                    final bloc = context.read<AccountsBloc>();
                    final done = bloc.stream
                        .firstWhere(
                          (s) => s is! AccountsLoaded || !s.isRefreshing,
                        )
                        .timeout(
                          const Duration(seconds: 5),
                          onTimeout: () => bloc.state,
                        );
                    bloc.add(const AccountsEvent.refreshed());
                    await done;
                  },
                  onFilterChanged: (next) => context
                      .read<AccountsBloc>()
                      .add(AccountsEvent.filterChanged(next)),
                  onAccountTap: (account) => context
                      .push(RouteConstants.accountDetailPath(account.id)),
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
    required this.summary,
    required this.filter,
    required this.obscured,
    required this.onRefresh,
    required this.onFilterChanged,
    required this.onAccountTap,
  });

  final Widget header;
  final AccountsSummaryEntity summary;
  final AccountFilter filter;
  final bool obscured;
  final Future<void> Function() onRefresh;
  final ValueChanged<AccountFilter> onFilterChanged;
  final ValueChanged<AccountEntity> onAccountTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final filtered = summary.accounts.where(filter.matches).toList();
    final activeAccounts = filtered.where((a) => a.active && a.liveBalanceMinor != 0).toList();
    final collapsedAccounts = filtered.where((a) => !a.active || a.liveBalanceMinor == 0).toList();
    final grouped = AccountsScreen.groupByType(activeAccounts);
    final showOverviewCards =
        filter == AccountFilter.myAccounts || filter == AccountFilter.all;
    final loanPair = showOverviewCards
        ? LiabilitySummaryCard.findPair(summary.accounts)
        : null;
    final activePiggyBanks = showOverviewCards
        ? summary.piggyBanks.where((p) => p.active).toList()
        : const <PiggyBankSummaryItem>[];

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
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.s4,
                AppSpacing.screenHorizontal,
                AppSpacing.s12,
              ),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    BlocSelector<AccountsBloc, AccountsState, bool>(
                      selector: (state) => state is AccountsLoaded && state.isOffline,
                      builder: (context, isOffline) {
                        if (!isOffline) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.s12),
                          child: _StatusPill(
                            icon: Icons.cloud_off_rounded,
                            label: 'common.offline_showing_cache'.tr(),
                            color: palette.pendingText,
                            backgroundColor: palette.pendingBg,
                          ),
                        );
                      },
                    ),
                    BlocSelector<AccountsBloc, AccountsState, String?>(
                      selector: (state) => state is AccountsLoaded ? state.errorMessage : null,
                      builder: (context, errorMessage) {
                        if (errorMessage == null) return const SizedBox.shrink();
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.s12),
                          child: _StatusPill(
                            icon: Icons.error_outline_rounded,
                            label: errorMessage,
                            color: palette.expenseText,
                            backgroundColor: palette.expenseBg,
                          ),
                        );
                      },
                    ),
                    AccountsHeroCard(
                      summary: summary,
                      obscured: obscured,
                    ),
                  ],
                ),
              ),
            ),
            SliverPinnedBar(
              height: AppSpacing.s56 + AppSpacing.s8,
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
                  child: SizedBox(
                    height: AppSpacing.s48,
                    child: Center(
                      child: AccountFilterChips(
                        selectedFilter: filter,
                        onSelected: onFilterChanged,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (summary.accounts.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'accounts.empty_title'.tr(),
                  message: 'accounts.empty_message'.tr(),
                  actionLabel: 'common.refresh'.tr(),
                  onAction: () => onRefresh(),
                ),
              )
            else if (filtered.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.filter_list_off_rounded,
                  title: 'accounts.empty_filter_title'.tr(),
                  message: 'accounts.empty_filter_message'.tr(),
                  actionLabel: 'accounts.filter_all'.tr(),
                  onAction: () => onFilterChanged(AccountFilter.all),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenHorizontal,
                  AppSpacing.s8,
                  AppSpacing.screenHorizontal,
                  AppSpacing.floatingDockClearance,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    for (var i = 0; i < grouped.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.s16),
                      AccountGroupSection(
                        title: _groupTitle(grouped[i].$1),
                        accounts: grouped[i].$2,
                        obscured: obscured,
                        onAccountTap: onAccountTap,
                      ),
                    ],
                    if (loanPair != null) ...[
                      const SizedBox(height: AppSpacing.s16),
                      LiabilitySummaryCard(
                        nominee: loanPair.nominee,
                        liability: loanPair.liability,
                        nextDueDate: summary.nextLoanDueDate,
                        obscured: obscured,
                      ),
                    ],
                    if (activePiggyBanks.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s16),
                      PiggyBanksCard(
                        piggyBanks: activePiggyBanks,
                        obscured: obscured,
                      ),
                    ],
                    if (collapsedAccounts.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s16),
                      Theme(
                        data: Theme.of(context).copyWith(dividerColor: AppColors.transparent),
                        child: ExpansionTile(
                          tilePadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
                          childrenPadding: const EdgeInsets.only(top: AppSpacing.s8),
                          title: Text(
                            'accounts.collapsed_section'.tr(
                              namedArgs: {'count': '${collapsedAccounts.length}'},
                            ),
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: palette.textSecondary,
                                ),
                          ),
                          children: [
                            AccountGroupSection(
                              title: 'accounts.collapsed_label'.tr(),
                              accounts: collapsedAccounts,
                              obscured: obscured,
                              onAccountTap: onAccountTap,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ]),
                ),
              ),
          ],
        ),
        if (topInset > 0) StatusBarFadeOverlay(topInset: topInset),
      ],
      ),
    );
  }

  static String _groupTitle(String groupKey) {
    return switch (groupKey) {
      AccountsScreen.assetsGroupKey => 'accounts.group_assets'.tr(),
      AccountsScreen.liabilitiesGroupKey => 'accounts.group_liabilities'.tr(),
      AccountsScreen.expensesGroupKey => 'accounts.group_expenses'.tr(),
      AccountsScreen.revenueGroupKey => 'accounts.group_revenue'.tr(),
      _ => 'accounts.group_system'.tr(),
    };
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: GrainSurface(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
        color: backgroundColor,
        borderRadius: AppRadius.brStadium,
        grainStrength: 0.035,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: AppSpacing.iconSm, color: color),
            const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
