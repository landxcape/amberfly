import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/search_state.dart';
import 'package:amberfly/features/transactions/presentation/widgets/budget_picker_sheet.dart';
import 'package:amberfly/features/transactions/presentation/widgets/editor_sections.dart';
import 'package:amberfly/features/transactions/presentation/widgets/record_detail_sheet.dart';
import 'package:amberfly/features/transactions/presentation/widgets/search_filter_bar.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Dedicated debounced SQL search screen for transactions.
class SearchScreen extends StatelessWidget {
  const SearchScreen({
    super.key,
    this.initialCategoryId,
    this.initialBudgetId,
    this.initialTag,
    this.initialUnbudgetedOnly = false,
    this.initialStartDate,
    this.initialEndDate,
  });

  final String? initialCategoryId;
  final String? initialBudgetId;
  final String? initialTag;
  final bool initialUnbudgetedOnly;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SearchBloc>(
      create: (_) => sl<SearchBloc>()
        ..add(
          SearchStarted(
            initialCategoryId: initialCategoryId,
            initialBudgetId: initialBudgetId,
            initialTag: initialTag,
            initialUnbudgetedOnly: initialUnbudgetedOnly,
            initialStartDate: initialStartDate,
            initialEndDate: initialEndDate,
          ),
        ),
      child: _SearchView(
        hasInitialFilter:
            (initialCategoryId != null && initialCategoryId!.isNotEmpty) ||
                (initialBudgetId != null && initialBudgetId!.isNotEmpty) ||
                (initialTag != null && initialTag!.isNotEmpty) ||
                initialUnbudgetedOnly ||
                initialStartDate != null ||
                initialEndDate != null,
      ),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView({required this.hasInitialFilter});

  final bool hasInitialFilter;

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openBudgetFilter(SearchBloc bloc, SearchState state) async {
    final result = await BudgetPickerSheet.show(
      context: context,
      budgets: state.budgets,
      selectedBudgetId: state.budgetFilter,
    );
    if (result == null || !mounted) return;
    bloc.add(SearchBudgetFilterChanged(result.budgetId));
  }

  Future<void> _onResultTap(
    TransactionEntity tx, {
    required bool obscured,
  }) async {
    final action = await RecordDetailSheet.show(
      context,
      transaction: tx,
      obscured: obscured,
    );
    if (action == null || !mounted) return;

    final bloc = context.read<SearchBloc>();
    switch (action) {
      case RecordDetailAction.edit:
        await context.push<void>(RouteConstants.transactionEditPath(tx.localId));
        if (mounted) bloc.add(const SearchRefreshed());
      case RecordDetailAction.duplicate:
        await context.push<void>(
          RouteConstants.transactionDuplicatePath(tx.localId),
        );
        if (mounted) bloc.add(const SearchRefreshed());
      case RecordDetailAction.delete:
        bloc.add(SearchDeleteRequested(tx.localId));
    }
  }

  void _handleEffect(SearchEffect effect) {
    final messenger = ScaffoldMessenger.of(context);
    final bloc = context.read<SearchBloc>();

    switch (effect) {
      case SearchDeleted(:final localId):
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('transactions.deleted_local'.tr()),
              duration: AppMotion.undoDuration,
              action: SnackBarAction(
                label: 'common.undo'.tr(),
                onPressed: () => bloc.add(SearchRestoreRequested(localId)),
              ),
            ),
          );
      case SearchActionFailed(:final error):
        messenger.showSnackBar(
          SnackBar(
            content: Text(error.displayMessage),
            duration: AppMotion.snackDuration,
          ),
        );
    }
    bloc.add(const SearchEffectCleared());
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final hideBalances = PrivacyPreferencesScope.isHiddenOf(context);

    return BlocConsumer<SearchBloc, SearchState>(
      listenWhen: (previous, current) =>
          current.effect != null && previous.effect != current.effect,
      listener: (context, state) {
        if (state.effect != null) _handleEffect(state.effect!);
      },
      buildWhen: (previous, current) =>
          previous.hasQueryOrFilter != current.hasQueryOrFilter ||
          previous.typeFilter != current.typeFilter ||
          previous.categoryFilter != current.categoryFilter ||
          previous.budgetFilter != current.budgetFilter ||
          previous.tagFilter != current.tagFilter ||
          previous.unbudgetedOnly != current.unbudgetedOnly ||
          previous.budgets != current.budgets ||
          previous.availableTags != current.availableTags ||
          previous.startDateFilter != current.startDateFilter ||
          previous.endDateFilter != current.endDateFilter ||
          previous.pendingOnly != current.pendingOnly ||
          previous.isLoading != current.isLoading ||
          previous.error != current.error ||
          previous.results != current.results,
      builder: (context, state) {
        final bloc = context.read<SearchBloc>();
        final hasFilter = state.hasQueryOrFilter;
        final topInset = MediaQuery.paddingOf(context).top;
        final bottomInset = MediaQuery.paddingOf(context).bottom;

        return Scaffold(
          backgroundColor: palette.bg,
          body: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  if (topInset > 0) SliverTopInsetSpacer(topInset),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.s4,
                        AppSpacing.floatingHeaderTopMargin,
                        AppSpacing.screenHorizontal,
                        AppSpacing.s0,
                      ),
                      child: SizedBox(
                        height: AppSpacing.floatingHeaderHeight,
                        child: Row(
                          children: [
                            BackButton(color: palette.textPrimary),
                            const SizedBox(width: AppSpacing.s4),
                            Expanded(
                              child: Semantics(
                                header: true,
                                child: Text(
                                  'transactions.search_title'.tr(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.titleLarge?.copyWith(
                                    color: palette.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverPinnedBar(
                    height: AppSpacing.minTouchTarget + AppSpacing.s16,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenHorizontal,
                        AppSpacing.s8,
                        AppSpacing.screenHorizontal,
                        AppSpacing.s8,
                      ),
                      child: RefractGlass.chrome(
      color: palette.bg,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(18),
                        ),
                        showShadow: false,
                        padding: const EdgeInsets.only(
                          left: AppSpacing.s16,
                          right: AppSpacing.s4,
                        ),
                        child: SizedBox(
                          height: AppSpacing.minTouchTarget,
                          child: Row(
                            children: [
                              Icon(
                                Icons.search_rounded,
                                size: AppSpacing.iconSm,
                                color: palette.textSecondary,
                              ),
                              const SizedBox(width: AppSpacing.s8),
                              Expanded(
                                child: TextField(
                                  controller: _controller,
                                  autofocus: !widget.hasInitialFilter,
                                  onChanged: (value) =>
                                      bloc.add(SearchQueryChanged(value)),
                                  textInputAction: TextInputAction.search,
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: palette.textPrimary,
                                  ),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: EdgeInsets.zero,
                                    hintText: 'transactions.search_title'.tr(),
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    filled: false,
                                    hintStyle: textTheme.bodyLarge?.copyWith(
                                      color: palette.textTertiary,
                                    ),
                                  ),
                                ),
                              ),
                              if (hasFilter)
                                IconButton(
                                  onPressed: () {
                                    _controller.clear();
                                    bloc.add(const SearchAllCleared());
                                  },
                                  tooltip: 'common.clear'.tr(),
                                  constraints: const BoxConstraints(
                                    minWidth: AppSpacing.minTouchTarget,
                                    minHeight: AppSpacing.minTouchTarget,
                                  ),
                                  icon: Icon(
                                    Icons.close_rounded,
                                    size: AppSpacing.iconSm,
                                    color: palette.textSecondary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SearchFilterBar(
                      categoryLabel: state.categoryFilter != null
                          ? searchCategoryChipLabel(state)
                          : null,
                      budgetLabel: state.budgetFilter != null
                          ? searchBudgetChipLabel(state)
                          : null,
                      tagLabel: state.tagFilter,
                      showBudgetPicker: state.budgets.isNotEmpty,
                      showUnbudgetedChip: state.budgets.isNotEmpty ||
                          state.budgetFilter != null ||
                          state.unbudgetedOnly,
                      unbudgetedOnly: state.unbudgetedOnly,
                      dateLabel: (state.startDateFilter != null ||
                              state.endDateFilter != null)
                          ? searchDateChipLabel(state)
                          : null,
                      typeFilter: state.typeFilter,
                      pendingOnly: state.pendingOnly,
                      onClearCategory: () =>
                          bloc.add(const SearchCategoryCleared()),
                      onClearBudget: () =>
                          bloc.add(const SearchBudgetFilterChanged(null)),
                      onOpenBudgetPicker: () => _openBudgetFilter(bloc, state),
                      onClearTag: () =>
                          bloc.add(const SearchTagFilterChanged(null)),
                      onOpenTagPicker: () async {
                        final tag = await showEditorAddTagDialog(
                          context,
                          suggestedTags: state.availableTags,
                          title: 'transactions.filter_by_tag'.tr(),
                          confirmLabel: 'common.apply'.tr(),
                        );
                        if (tag == null || !mounted) return;
                        bloc.add(SearchTagFilterChanged(tag));
                      },
                      onToggleUnbudgeted: () => bloc.add(
                        SearchUnbudgetedToggled(!state.unbudgetedOnly),
                      ),
                      onClearDate: () => bloc.add(const SearchDateCleared()),
                      onToggleType: (type) => bloc.add(SearchTypeToggled(type)),
                      onTogglePending: () =>
                          bloc.add(const SearchPendingToggled()),
                    ),
                  ),
                  if (hasFilter && !state.isLoading && state.error == null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontal,
                          AppSpacing.s4,
                          AppSpacing.screenHorizontal,
                          AppSpacing.s8,
                        ),
                        child: Text(
                          'transactions.search_matches'.tr(
                            namedArgs: <String, String>{
                              'count': state.results.length.toString(),
                            },
                          ),
                          style: textTheme.labelMedium?.copyWith(
                            color: palette.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  _buildBodySliver(bloc, state, palette, hideBalances),
                  SliverPadding(
                    padding: EdgeInsets.only(
                      bottom: bottomInset + AppSpacing.s24,
                    ),
                  ),
                ],
              ),
              if (topInset > 0) StatusBarFadeOverlay(topInset: topInset),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBodySliver(
    SearchBloc bloc,
    SearchState state,
    AmberflyThemeExtension palette,
    bool hideBalances,
  ) {
    if (!state.hasQueryOrFilter) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: EmptyStateView(
          icon: Icons.search_rounded,
          title: 'transactions.search_title'.tr(),
          message: 'transactions.search_empty_hint'.tr(),
        ),
      );
    }
    if (state.isLoading) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: DelayedLoadingView(semanticLabel: 'common.loading'.tr()),
      );
    }
    if (state.error != null) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: ErrorStateView(
          title: 'common.error_title'.tr(),
          message: state.error!.displayMessage,
          retryLabel: 'common.retry'.tr(),
          onRetry: () => bloc.add(const SearchRefreshed()),
        ),
      );
    }
    if (state.results.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: EmptyStateView(
          icon: Icons.search_off_rounded,
          title: 'transactions.no_results_title'.tr(),
          message: 'transactions.no_results_message'.tr(),
          actionLabel: 'transactions.clear_filters'.tr(),
          onAction: () {
            _controller.clear();
            bloc.add(const SearchAllCleared());
          },
        ),
      );
    }

    final trimmedQuery = state.query.trim();
    return SliverList.builder(
      itemCount: state.results.length,
      itemBuilder: (context, index) {
        final tx = state.results[index];
        final isLast = index == state.results.length - 1;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SearchResultTile(
              tx: tx,
              query: trimmedQuery,
              obscured: hideBalances,
              onTap: () => _onResultTap(tx, obscured: hideBalances),
            ),
            if (!isLast)
              Divider(
                height: AppSpacing.hairlineBorder,
                thickness: AppSpacing.hairlineBorder,
                indent: AppSpacing.screenHorizontal +
                    AppSpacing.s40 +
                    AppSpacing.s12,
                endIndent: AppSpacing.screenHorizontal,
                color: palette.border.withValues(alpha: 0.45),
              ),
          ],
        );
      },
    );
  }
}

class _SearchResultTile extends StatelessWidget {
  const _SearchResultTile({
    required this.tx,
    required this.query,
    required this.obscured,
    required this.onTap,
  });

  final TransactionEntity tx;
  final String query;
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
    final iconInfo = isTransfer ? null : CategoryIconMap.resolve(title, palette);
    final badgeBg = isTransfer
        ? palette.transferBg
        : iconInfo!.color.withValues(alpha: 0.14);
    final badgeFg = isTransfer ? palette.transferText : iconInfo!.color;
    final badgeIcon = isTransfer ? Icons.swap_horiz_rounded : iconInfo!.icon;

    final dateStr = DateFormat.MMMd().format(tx.date);
    final accountPart = isTransfer
        ? '${tx.sourceName ?? '—'} → ${tx.destinationName ?? '—'}'
        : (tx.type == TransactionTypes.deposit
            ? (tx.destinationName ?? tx.sourceName)
            : (tx.sourceName ?? tx.destinationName));
    final notePart = (tx.notes != null && tx.notes!.trim().isNotEmpty)
        ? tx.notes!.trim()
        : (!isTransfer &&
                tx.description.trim().isNotEmpty &&
                tx.description.trim() != title
            ? tx.description.trim()
            : null);

    final subtitle = <String>[
      dateStr,
      if (accountPart != null && accountPart.isNotEmpty) accountPart,
      if (notePart != null) '"$notePart"',
    ].join(' · ');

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
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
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
                child: Icon(badgeIcon, size: AppSpacing.iconSm, color: badgeFg),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: _HighlightedText(
                            text: title,
                            query: query,
                            style: textTheme.titleMedium?.copyWith(
                              color: palette.textPrimary,
                            ),
                            highlightColor: palette.accentContainer,
                            highlightTextColor: palette.accentText,
                          ),
                        ),
                        if (isPending || isFailed) ...[
                          const SizedBox(width: AppSpacing.s6),
                          Icon(
                            isFailed
                                ? Icons.error_outline_rounded
                                : Icons.cloud_off_rounded,
                            size: AppSpacing.iconXs,
                            color: isFailed
                                ? palette.expenseText
                                : palette.pendingText,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    _HighlightedText(
                      text: subtitle,
                      query: query,
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.textSecondary,
                      ),
                      highlightColor: palette.accentContainer,
                      highlightTextColor: palette.accentText,
                    ),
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
}

class _HighlightedText extends StatelessWidget {
  const _HighlightedText({
    required this.text,
    required this.query,
    required this.highlightColor,
    this.highlightTextColor,
    this.style,
  });

  final String text;
  final String query;
  final Color highlightColor;
  final Color? highlightTextColor;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (query.isEmpty) {
      return Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      );
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final spans = <TextSpan>[];
    var start = 0;

    while (start < text.length) {
      final index = lowerText.indexOf(lowerQuery, start);
      if (index < 0) {
        spans.add(TextSpan(text: text.substring(start)));
        break;
      }
      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index)));
      }
      spans.add(
        TextSpan(
          text: text.substring(index, index + query.length),
          style: TextStyle(
            backgroundColor: highlightColor,
            color: highlightTextColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
      start = index + query.length;
    }

    return Text.rich(
      TextSpan(style: style, children: spans),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
