import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_bloc.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_event.dart';
import 'package:amberfly/features/categories/presentation/bloc/categories_state.dart';
import 'package:amberfly/features/categories/presentation/widgets/category_list_tile.dart';
import 'package:amberfly/features/categories/presentation/widgets/create_category_sheet.dart';
import 'package:amberfly/shared/widgets/glass/floating_add_fab.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final header = Row(
      children: [
        const Padding(
          padding: EdgeInsets.only(left: AppSpacing.s4),
          child: BackButton(),
        ),
        Expanded(
          child: ScrollingPageHeader(
            title: 'categories.title'.tr(),
            actions: [
              IconButton(
                onPressed: () => context
                    .read<CategoriesBloc>()
                    .add(const CategoriesEvent.refreshed()),
                tooltip: 'common.refresh'.tr(),
                constraints: const BoxConstraints(
                  minWidth: AppSpacing.minTouchTarget,
                  minHeight: AppSpacing.minTouchTarget,
                ),
                icon: Icon(
                  Icons.refresh_rounded,
                  size: AppSpacing.iconSm,
                  color: palette.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocConsumer<CategoriesBloc, CategoriesState>(
        listenWhen: (previous, current) {
          if (current is! CategoriesLoaded) return false;
          if (current.feedbackKey == null) return false;
          if (previous is! CategoriesLoaded) return true;
          return current.feedbackTick != previous.feedbackTick;
        },
        listener: (context, state) {
          if (state is CategoriesLoaded && state.feedbackKey != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(state.feedbackKey!.tr())),
              );
          }
        },
        builder: (context, state) {
          return switch (state) {
            CategoriesInitial() || CategoriesLoading() => SafeArea(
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
            CategoriesError(:final error) => SafeArea(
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
                            .read<CategoriesBloc>()
                            .add(const CategoriesEvent.started()),
                      ),
                    ),
                  ],
                ),
              ),
            CategoriesLoaded(
              :final categories,
              :final isCreating,
              :final isOffline,
              :final errorMessage,
            ) =>
              _LoadedBody(
                header: header,
                categories: categories,
                isCreating: isCreating,
                isOffline: isOffline,
                errorMessage: errorMessage,
                onRefresh: () async {
                  final bloc = context.read<CategoriesBloc>();
                  final done = bloc.stream
                      .firstWhere(
                        (s) => s is! CategoriesLoaded || !s.isRefreshing,
                      )
                      .timeout(
                        const Duration(seconds: 5),
                        onTimeout: () => bloc.state,
                      );
                  bloc.add(const CategoriesEvent.refreshed());
                  await done;
                },
                onCreateTap: () => _openCreateSheet(context),
                onCategoryTap: (category) => _openEditSheet(context, category),
              ),
          };
        },
      ),
    );
  }

  void _openCreateSheet(BuildContext context) {
    final bloc = context.read<CategoriesBloc>();
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => CreateCategorySheet(
        onCreate: ({required name, color, notes, iconKey}) {
          bloc.add(
            CategoriesEvent.created(
              name: name,
              color: color,
              notes: notes,
              iconKey: iconKey,
            ),
          );
        },
      ),
    );
  }

  void _openEditSheet(BuildContext context, CategoryEntity category) {
    final bloc = context.read<CategoriesBloc>();
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => CreateCategorySheet(
        initialCategory: category,
        onCreate: ({required name, color, notes, iconKey}) {
          bloc.add(
            CategoriesEvent.created(
              name: name,
              color: color,
              notes: notes,
              iconKey: iconKey,
            ),
          );
        },
        onUpdate: ({required id, required name, color, notes, iconKey, required syncRemote}) {
          bloc.add(
            CategoriesEvent.updated(
              id: id,
              name: name,
              color: color,
              notes: notes,
              iconKey: iconKey,
              syncRemote: syncRemote,
            ),
          );
        },
      ),
    );
  }
}

enum _CategoryTab { all, expense, income, other }

class _LoadedBody extends StatefulWidget {
  const _LoadedBody({
    required this.header,
    required this.categories,
    required this.isCreating,
    required this.isOffline,
    required this.errorMessage,
    required this.onRefresh,
    required this.onCreateTap,
    required this.onCategoryTap,
  });

  final Widget header;
  final List<CategoryEntity> categories;
  final bool isCreating;
  final bool isOffline;
  final String? errorMessage;
  final Future<void> Function() onRefresh;
  final VoidCallback onCreateTap;
  final ValueChanged<CategoryEntity> onCategoryTap;

  @override
  State<_LoadedBody> createState() => _LoadedBodyState();
}

class _LoadedBodyState extends State<_LoadedBody> {
  final ValueNotifier<_CategoryTab> _selectedTab =
      ValueNotifier<_CategoryTab>(_CategoryTab.all);

  @override
  void dispose() {
    _selectedTab.dispose();
    super.dispose();
  }

  List<CategoryEntity> _filteredCategories(_CategoryTab selectedTab) {
    return switch (selectedTab) {
      _CategoryTab.all => widget.categories,
      _CategoryTab.expense =>
        widget.categories.where((c) => c.usedForExpense).toList(),
      _CategoryTab.income =>
        widget.categories.where((c) => c.usedForIncome).toList(),
      _CategoryTab.other => widget.categories
          .where((c) => !c.usedForExpense && !c.usedForIncome && !c.usedForTransfer)
          .toList(),
    };
  }

  String _tabLabel(_CategoryTab tab) => switch (tab) {
        _CategoryTab.all => 'categories.filter_all'.tr(),
        _CategoryTab.expense => 'categories.filter_expense'.tr(),
        _CategoryTab.income => 'categories.filter_income'.tr(),
        _CategoryTab.other => 'categories.filter_other'.tr(),
      };

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final hairline = palette.border.withValues(alpha: 0.45);

    return AmberflyRefreshHost(
      onRefresh: widget.onRefresh,
      topInset: topInset,
      child: Stack(
        children: [
          ValueListenableBuilder<_CategoryTab>(
            valueListenable: _selectedTab,
            builder: (context, selectedTab, _) {
              final categories = _filteredCategories(selectedTab);
              return CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  if (topInset > 0) SliverTopInsetSpacer(topInset),
                  SliverToBoxAdapter(child: widget.header),
                  if (widget.isOffline ||
                      widget.errorMessage != null ||
                      widget.isCreating)
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenHorizontal,
                        AppSpacing.s4,
                        AppSpacing.screenHorizontal,
                        AppSpacing.s4,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (widget.isOffline) ...[
                              _StatusPill(
                                icon: Icons.cloud_off_rounded,
                                label: 'common.offline_showing_cache'.tr(),
                                color: palette.pendingText,
                                backgroundColor: palette.pendingBg,
                              ),
                              const SizedBox(height: AppSpacing.s12),
                            ],
                            if (widget.errorMessage != null) ...[
                              _StatusPill(
                                icon: Icons.error_outline_rounded,
                                label: widget.errorMessage!,
                                color: palette.expenseText,
                                backgroundColor: palette.expenseBg,
                              ),
                              const SizedBox(height: AppSpacing.s12),
                            ],
                            if (widget.isCreating)
                              LinearProgressIndicator(
                                color: palette.accentText,
                                backgroundColor: palette.accentContainer,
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
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.s8,
                              ),
                              child: Row(
                                children: [
                                  for (final tab in _CategoryTab.values) ...[
                                    ChoiceChip(
                                      label: Text(_tabLabel(tab)),
                                      selected: selectedTab == tab,
                                      onSelected: (_) => _selectedTab.value = tab,
                                      shape: const StadiumBorder(),
                                      showCheckmark: false,
                                      selectedColor: palette.accentContainer,
                                      backgroundColor: AppColors.transparent,
                                      side: BorderSide.none,
                                      labelStyle: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                            color: selectedTab == tab
                                                ? palette.accentText
                                                : palette.textSecondary,
                                          ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppSpacing.s12,
                                        vertical: AppSpacing.s4,
                                      ),
                                    ),
                                    if (tab != _CategoryTab.values.last)
                                      const SizedBox(width: AppSpacing.s8),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (categories.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyStateView(
                        icon: Icons.category_outlined,
                        title: 'categories.empty_title'.tr(),
                        message: 'categories.empty_message'.tr(),
                        actionLabel: 'categories.create_action'.tr(),
                        onAction: widget.onCreateTap,
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.only(
                        top: AppSpacing.s4,
                        bottom: bottomInset + AppSpacing.floatingDockClearance,
                      ),
                      sliver: SliverList.separated(
                        itemCount: categories.length,
                        separatorBuilder: (_, _) => Divider(
                          height: AppSpacing.hairlineBorder,
                          indent: AppSpacing.screenHorizontal + 36 + AppSpacing.s12,
                          endIndent: AppSpacing.screenHorizontal,
                          color: hairline,
                        ),
                        itemBuilder: (_, index) {
                          final category = categories[index];
                          return CategoryListTile(
                            category: category,
                            onTap: () => widget.onCategoryTap(category),
                          );
                        },
                      ),
                    ),
                ],
              );
            },
          ),
          StatusBarFadeOverlay(topInset: topInset),
          if (widget.categories.isNotEmpty && !widget.isCreating)
            Positioned(
              right: AppSpacing.screenHorizontal,
              bottom: bottomInset + AppSpacing.s16,
              child: FloatingAddFab(
                semanticLabel: 'categories.create_action'.tr(),
                semanticHint: 'categories.create_title'.tr(),
                onTap: widget.onCreateTap,
              ),
            ),
        ],
      ),
    );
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
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
        decoration: ShapeDecoration(
          color: backgroundColor,
          shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
        ),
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
