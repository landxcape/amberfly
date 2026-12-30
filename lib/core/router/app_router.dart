import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_bloc.dart';
import 'package:amberfly/features/accounts/presentation/bloc/accounts_event.dart';
import 'package:amberfly/features/accounts/presentation/screens/account_details_screen.dart';
import 'package:amberfly/features/accounts/presentation/screens/accounts_screen.dart';
import 'package:amberfly/features/analysis/presentation/screens/analysis_screen.dart';
import 'package:amberfly/features/backup/presentation/bloc/backup_bloc.dart';
import 'package:amberfly/features/backup/presentation/screens/backup_screen.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_bloc.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_event.dart';
import 'package:amberfly/features/categories/presentation/screens/categories_screen.dart';
import 'package:amberfly/features/connection/presentation/screens/connection_screen.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/features/settings/presentation/screens/more_screen.dart';
import 'package:amberfly/features/settings/presentation/screens/palette_screen.dart';
import 'package:amberfly/features/settings/presentation/screens/settings_screen.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/screens/sync_queue_screen.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_status_pill_adapter.dart';
import 'package:amberfly/features/transactions/presentation/screens/home_screen.dart';
import 'package:amberfly/features/transactions/presentation/screens/search_screen.dart';
import 'package:amberfly/features/transactions/presentation/screens/transaction_editor_screen.dart';
import 'package:amberfly/shared/widgets/glass/floating_add_fab.dart';
import 'package:amberfly/shared/widgets/glass/floating_stadium_dock.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RouteConstants.root,
    routes: [
      StatefulShellRoute(
        builder: (context, state, navigationShell) => navigationShell,
        navigatorContainerBuilder: (context, navigationShell, children) {
          return _SwipeableAppShell(
            navigationShell: navigationShell,
            children: children,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.root,
                builder: (context, state) => HomeScreen(
                  syncStatusPill: const SyncStatusDotAdapter(),
                  onNewTransaction: () => context.push<void>(RouteConstants.transactionNew),
                  onEditTransaction: (localId) => context.push<void>(RouteConstants.transactionEditPath(localId)),
                  onDuplicateTransaction: (localId) => context.push<void>(RouteConstants.transactionDuplicatePath(localId)),
                  onOpenLedger: () => context.push<void>(RouteConstants.search),
                  onOpenAccounts: () => context.go(RouteConstants.accounts),
                  onLedgerChanged: () => context.read<SyncBloc>().add(const SyncEvent.refreshRequested()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.analysis,
                builder: (context, state) => const AnalysisScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.accounts,
                builder: (context, state) => BlocProvider<AccountsBloc>(
                  create: (_) => sl<AccountsBloc>()..add(const AccountsEvent.started()),
                  child: const AccountsScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.more,
                builder: (context, state) => BlocProvider<SettingsBloc>(
                  create: (_) => sl<SettingsBloc>()..add(const SettingsEvent.started()),
                  child: const MoreScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: RouteConstants.search,
        builder: (context, state) {
          final startRaw = state.uri.queryParameters['start'];
          final endRaw = state.uri.queryParameters['end'];
          return SearchScreen(
            initialCategoryId: state.uri.queryParameters['categoryId'],
            initialBudgetId: state.uri.queryParameters['budgetId'],
            initialTag: state.uri.queryParameters['tag'],
            initialUnbudgetedOnly:
                state.uri.queryParameters['unbudgetedOnly'] == 'true',
            initialStartDate: startRaw != null ? DateTime.tryParse(startRaw) : null,
            initialEndDate: endRaw != null ? DateTime.tryParse(endRaw) : null,
          );
        },
      ),
      GoRoute(
        path: RouteConstants.accountDetail,
        builder: (context, state) => AccountDetailsScreen(
          accountId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: RouteConstants.categories,
        builder: (context, state) => BlocProvider<CategoriesBloc>(
          create: (_) => sl<CategoriesBloc>()..add(const CategoriesEvent.started()),
          child: const CategoriesScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.settings,
        builder: (context, state) => BlocProvider<SettingsBloc>(
          create: (_) => sl<SettingsBloc>()..add(const SettingsEvent.started()),
          child: const SettingsScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.onboarding,
        builder: (context, state) => const ConnectionScreen(isOnboarding: true),
      ),
      GoRoute(
        path: RouteConstants.transactionNew,
        builder: (context, state) => TransactionEditorScreen(
          duplicateFromId: state.uri.queryParameters['duplicate'],
        ),
      ),
      GoRoute(
        path: RouteConstants.transactionEdit,
        builder: (context, state) => TransactionEditorScreen(
          transactionId: state.pathParameters['id'],
        ),
      ),
      GoRoute(
        path: RouteConstants.settingsSyncQueue,
        builder: (context, state) => const SyncQueueScreen(),
      ),
      GoRoute(
        path: RouteConstants.settingsConnection,
        builder: (context, state) => const ConnectionScreen(),
      ),
      GoRoute(
        path: RouteConstants.settingsBackup,
        builder: (context, state) => BlocProvider<BackupBloc>(
          create: (_) => sl<BackupBloc>()..add(const BackupEvent.started()),
          child: const BackupScreen(),
        ),
      ),
      GoRoute(
        path: RouteConstants.settingsPalette,
        builder: (context, state) => BlocProvider<SettingsBloc>(
          create: (_) => sl<SettingsBloc>()..add(const SettingsEvent.started()),
          child: const PaletteScreen(),
        ),
      ),
    ],
  );
}

class _SwipeableAppShell extends StatefulWidget {
  const _SwipeableAppShell({
    required this.navigationShell,
    required this.children,
  });

  final StatefulNavigationShell navigationShell;
  final List<Widget> children;

  @override
  State<_SwipeableAppShell> createState() => _SwipeableAppShellState();
}

class _SwipeableAppShellState extends State<_SwipeableAppShell> {
  late final PageController _pageController;
  bool _animatingFromTap = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.navigationShell.currentIndex);
  }

  @override
  void didUpdateWidget(covariant _SwipeableAppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    final target = widget.navigationShell.currentIndex;
    if (_pageController.hasClients &&
        !_animatingFromTap &&
        (_pageController.page?.round() ?? target) != target) {
      _jumpOrAnimateTo(target);
    }
  }

  Future<void> _jumpOrAnimateTo(int index) async {
    if (!_pageController.hasClients) return;
    final duration = AppMotion.durationFor(context, AppMotion.standard);
    if (duration == Duration.zero) {
      _pageController.jumpToPage(index);
      return;
    }
    _animatingFromTap = true;
    try {
      await _pageController.animateToPage(
        index,
        duration: duration,
        curve: AppMotion.curve,
      );
    } finally {
      _animatingFromTap = false;
    }
  }

  void _onSelectTab(int tab) {
    final isSame = tab == widget.navigationShell.currentIndex;
    widget.navigationShell.goBranch(tab, initialLocation: isSame);
    if (!isSame) {
      _jumpOrAnimateTo(tab);
    }
  }

  void _onPageChanged(int index) {
    if (_animatingFromTap) return;
    if (widget.navigationShell.currentIndex != index) {
      widget.navigationShell.goBranch(index, initialLocation: false);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = widget.navigationShell.currentIndex;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final dockBottom = bottomInset + AppSpacing.floatingDockBottomMargin;
    final fabBottom = dockBottom +
        AppSpacing.floatingDockHeight +
        AppSpacing.floatingFabBottomGap;

    final items = <StadiumDockItem>[
      StadiumDockItem(
        label: 'nav.records_tab'.tr(),
        icon: Icons.receipt_long_outlined,
        selectedIcon: Icons.receipt_long_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
      StadiumDockItem(
        label: 'nav.analysis_tab'.tr(),
        icon: Icons.bar_chart_outlined,
        selectedIcon: Icons.bar_chart_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
      StadiumDockItem(
        label: 'nav.accounts'.tr(),
        icon: Icons.account_balance_wallet_outlined,
        selectedIcon: Icons.account_balance_wallet_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
      StadiumDockItem(
        label: 'nav.more_tab'.tr(),
        icon: Icons.tune_outlined,
        selectedIcon: Icons.tune_rounded,
        semanticHint: 'nav.open_hint'.tr(),
      ),
    ];

    return PopScope(
      canPop: selectedIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && selectedIndex != 0) {
          _onSelectTab(0);
        }
      },
      child: Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: PageView(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              physics: const ClampingScrollPhysics(),
              children: [
                for (final child in widget.children) _KeepAliveBranch(child: child),
              ],
            ),
          ),
          Positioned(
            left: AppSpacing.screenHorizontal,
            right: AppSpacing.screenHorizontal,
            bottom: fabBottom,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSpacing.maxContentWidth,
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FloatingAddFab(
                    semanticLabel: 'nav.quick_add'.tr(),
                    semanticHint: 'nav.quick_add_hint'.tr(),
                    onTap: () => context.push(RouteConstants.transactionNew),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: AppSpacing.screenHorizontal,
            right: AppSpacing.screenHorizontal,
            bottom: dockBottom,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSpacing.maxContentWidth,
                ),
                child: RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _pageController,
                    builder: (context, _) {
                      final offset = _pageController.hasClients
                          ? (_pageController.page ?? selectedIndex.toDouble())
                          : selectedIndex.toDouble();
                      return FloatingStadiumDock(
                        items: items,
                        selectedIndex: selectedIndex,
                        pageOffset: offset,
                        onSelected: _onSelectTab,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }
}

class _KeepAliveBranch extends StatefulWidget {
  const _KeepAliveBranch({required this.child});

  final Widget child;

  @override
  State<_KeepAliveBranch> createState() => _KeepAliveBranchState();
}

class _KeepAliveBranchState extends State<_KeepAliveBranch>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
