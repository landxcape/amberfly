import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:amberfly/features/accounts/presentation/bloc/account_details_bloc.dart';
import 'package:amberfly/features/accounts/presentation/widgets/account_details_sections.dart';
import 'package:amberfly/features/accounts/presentation/widgets/adjust_balance_sheet.dart';
import 'package:amberfly/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:amberfly/features/transactions/presentation/widgets/record_detail_sheet.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({
    super.key,
    required this.accountId,
    this.obscured = false,
  });

  final String accountId;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AccountDetailsBloc>(
      create: (_) => sl<AccountDetailsBloc>()
        ..add(AccountDetailsStarted(accountId: accountId)),
      child: _AccountDetailsView(
        accountId: accountId,
        obscured: obscured,
      ),
    );
  }
}

class _AccountDetailsView extends StatelessWidget {
  const _AccountDetailsView({
    required this.accountId,
    required this.obscured,
  });

  final String accountId;
  final bool obscured;

  void _reload(BuildContext context, {required bool sortAscending}) {
    context.read<AccountDetailsBloc>().add(
          AccountDetailsStarted(
            accountId: accountId,
            sortAscending: sortAscending,
          ),
        );
  }

  Future<void> _onRecordTap(
    BuildContext context, {
    required String localId,
    required bool sortAscending,
    required bool effectiveObscured,
  }) async {
    final repo = sl<TransactionsRepository>();
    final result = await repo.getTransactionById(localId);
    if (!context.mounted) return;
    final tx = result.fold((_) => null, (value) => value);
    if (tx == null) {
      await context.push<void>(RouteConstants.transactionEditPath(localId));
      if (context.mounted) _reload(context, sortAscending: sortAscending);
      return;
    }

    final action = await RecordDetailSheet.show(
      context,
      transaction: tx,
      obscured: effectiveObscured,
    );
    if (action == null || !context.mounted) return;

    switch (action) {
      case RecordDetailAction.edit:
        await context.push<void>(RouteConstants.transactionEditPath(tx.localId));
        if (context.mounted) _reload(context, sortAscending: sortAscending);
      case RecordDetailAction.duplicate:
        await context.push<void>(
          RouteConstants.transactionDuplicatePath(tx.localId),
        );
        if (context.mounted) _reload(context, sortAscending: sortAscending);
      case RecordDetailAction.delete:
        final deleteResult = await repo.deleteTransaction(tx.localId);
        if (!context.mounted) return;
        final deleteError = deleteResult.fold((e) => e, (_) => null);
        final messenger = ScaffoldMessenger.of(context);
        if (deleteError != null) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(deleteError.displayMessage),
              duration: AppMotion.snackDuration,
            ),
          );
          return;
        }
        final bloc = context.read<AccountDetailsBloc>();
        _reload(context, sortAscending: sortAscending);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('transactions.deleted_local'.tr()),
              duration: AppMotion.undoDuration,
              action: SnackBarAction(
                label: 'common.undo'.tr(),
                onPressed: () async {
                  final restoreResult =
                      await repo.restoreTransaction(tx.localId);
                  final restoreError =
                      restoreResult.fold((e) => e, (_) => null);
                  if (restoreError != null) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(restoreError.displayMessage),
                        duration: AppMotion.snackDuration,
                      ),
                    );
                    return;
                  }
                  if (!bloc.isClosed) {
                    bloc.add(
                      AccountDetailsStarted(
                        accountId: accountId,
                        sortAscending: sortAscending,
                      ),
                    );
                  }
                },
              ),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveObscured =
        obscured || PrivacyPreferencesScope.isHiddenOf(context);

    return BlocConsumer<AccountDetailsBloc, AccountDetailsState>(
      listenWhen: (previous, current) {
        if (current is! AccountDetailsLoaded || current.effect == null) {
          return false;
        }
        if (previous is! AccountDetailsLoaded) return true;
        return previous.effect != current.effect;
      },
      listener: (context, state) {
        if (state is! AccountDetailsLoaded) return;
        final effect = state.effect;
        if (effect == null) return;
        final message = switch (effect) {
          AccountDetailsAdjustmentSaved() => 'account_detail.adjust_saved'.tr(),
          AccountDetailsAdjustmentFailed(:final message) => message,
        };
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
        context
            .read<AccountDetailsBloc>()
            .add(const AccountDetailsEffectCleared());
      },
      buildWhen: (previous, current) {
        if (previous is AccountDetailsLoaded &&
            current is AccountDetailsLoaded) {
          return previous.accountId != current.accountId ||
              previous.account != current.account ||
              previous.records != current.records ||
              previous.totalCount != current.totalCount ||
              previous.sortAscending != current.sortAscending ||
              previous.hasMore != current.hasMore ||
              previous.isAdjusting != current.isAdjusting;
        }
        return previous != current;
      },
      builder: (context, state) {
        final account =
            state is AccountDetailsLoaded ? state.account : null;
        final canAdjust =
            account != null && account.type == FireflyAccountTypes.asset;

        final title = account?.name ?? 'account_detail.title'.tr();
        final header = Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: AppSpacing.s4),
              child: BackButton(),
            ),
            Expanded(
              child: ScrollingPageHeader(title: title),
            ),
          ],
        );

        return Scaffold(
          extendBody: true,
          body: switch (state) {
            AccountDetailsInitial() || AccountDetailsLoading() => SafeArea(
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
            AccountDetailsError(:final error) => SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    header,
                    Expanded(
                      child: ErrorStateView(
                        title: 'common.error_title'.tr(),
                        message: error.displayMessage,
                        retryLabel: 'common.retry'.tr(),
                        onRetry: () => context.read<AccountDetailsBloc>().add(
                              AccountDetailsStarted(accountId: accountId),
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            AccountDetailsLoaded() => _AccountDetailsBody(
                header: header,
                state: state,
                obscured: effectiveObscured,
                onToggleSort: () => context
                    .read<AccountDetailsBloc>()
                    .add(const AccountDetailsSortToggled()),
                onAdjustBalance: !canAdjust || state.isAdjusting
                    ? null
                    : () async {
                        final result = await showAdjustBalanceSheet(
                          context,
                          account: account,
                        );
                        if (result == null || !context.mounted) return;
                        context.read<AccountDetailsBloc>().add(
                              AccountDetailsBalanceAdjusted(
                                targetBalanceMinor: result.targetBalanceMinor,
                                note: result.note,
                              ),
                            );
                      },
                onLoadMore: () => context
                    .read<AccountDetailsBloc>()
                    .add(const AccountDetailsLoadMoreRequested()),
                onRecordTap: (localId) => _onRecordTap(
                  context,
                  localId: localId,
                  sortAscending: state.sortAscending,
                  effectiveObscured: effectiveObscured,
                ),
                onRefresh: () async {
                  final bloc = context.read<AccountDetailsBloc>();
                  final done = bloc.stream
                      .firstWhere((s) => s is! AccountDetailsLoading)
                      .timeout(
                        const Duration(seconds: 5),
                        onTimeout: () => bloc.state,
                      );
                  bloc.add(
                    AccountDetailsStarted(
                      accountId: accountId,
                      sortAscending: state.sortAscending,
                    ),
                  );
                  await done;
                },
                onRetry: () => context.read<AccountDetailsBloc>().add(
                      AccountDetailsStarted(
                        accountId: accountId,
                        sortAscending: state.sortAscending,
                      ),
                    ),
              ),
          },
        );
      },
    );
  }
}

class _AccountDetailsBody extends StatelessWidget {
  const _AccountDetailsBody({
    required this.header,
    required this.state,
    required this.obscured,
    required this.onToggleSort,
    this.onAdjustBalance,
    required this.onLoadMore,
    required this.onRecordTap,
    required this.onRefresh,
    required this.onRetry,
  });

  final Widget header;
  final AccountDetailsLoaded state;
  final bool obscured;
  final VoidCallback onToggleSort;
  final VoidCallback? onAdjustBalance;
  final VoidCallback onLoadMore;
  final ValueChanged<String> onRecordTap;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final topInset = MediaQuery.paddingOf(context).top;
    final account = state.account;
    final grouped = _groupByMonth(state.records);

    return AmberflyRefreshHost(
      onRefresh: onRefresh,
      topInset: topInset,
      child: Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            final liveState = context.read<AccountDetailsBloc>().state;
            if (notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent - 200 &&
                liveState is AccountDetailsLoaded &&
                liveState.hasMore &&
                !liveState.isLoadingMore) {
              onLoadMore();
            }
            return false;
          },
          child: CustomScrollView(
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
                      if (account != null)
                        AccountHeaderCard(
                          account: account,
                          obscured: obscured,
                        ),
                      const SizedBox(height: AppSpacing.s12),
                      AccountControlsBar(
                        totalCount: state.totalCount,
                        sortAscending: state.sortAscending,
                        onToggleSort: onToggleSort,
                        onAdjustBalance: onAdjustBalance,
                      ),
                    ],
                  ),
                ),
              ),
              if (state.records.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyStateView(
                    icon: Icons.receipt_long_outlined,
                    title: 'transactions.empty_title'.tr(),
                    message: 'transactions.empty_message'.tr(),
                    actionLabel: 'common.retry'.tr(),
                    onAction: onRetry,
                  ),
                )
              else ...[
                for (var i = 0; i < grouped.length; i++)
                  SliverMainAxisGroup(
                    slivers: [
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: AccountMonthHeaderDelegate(
                          monthLabel: grouped[i].$1,
                          backgroundColor: palette.bg,
                          borderColor: palette.border,
                          textColor: palette.textSecondary,
                          textStyle: textTheme.labelMedium,
                        ),
                      ),
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.s0,
                          AppSpacing.s4,
                          AppSpacing.s0,
                          i == grouped.length - 1 ? AppSpacing.s0 : AppSpacing.s12,
                        ),
                        sliver: SliverList.builder(
                          itemCount: grouped[i].$2.length,
                          itemBuilder: (context, index) {
                            final records = grouped[i].$2;
                            final isLast = index == records.length - 1;
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AccountTransactionRow(
                                  accountId: state.accountId,
                                  record: records[index],
                                  obscured: obscured,
                                  onTap: () => onRecordTap(records[index].localId),
                                ),
                                if (!isLast)
                                  Divider(
                                    height: AppSpacing.hairlineBorder,
                                    indent: AppSpacing.screenHorizontal,
                                    endIndent: AppSpacing.screenHorizontal,
                                    color: palette.border.withValues(alpha: 0.45),
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal,
                    AppSpacing.s0,
                    AppSpacing.screenHorizontal,
                    MediaQuery.paddingOf(context).bottom + AppSpacing.s24,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BlocSelector<AccountDetailsBloc, AccountDetailsState,
                            String?>(
                          selector: (s) =>
                              s is AccountDetailsLoaded ? s.loadMoreError : null,
                          builder: (context, loadMoreError) {
                            if (loadMoreError == null) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: AppSpacing.s12),
                              child: Text(
                                loadMoreError,
                                style: textTheme.labelSmall?.copyWith(
                                  color: palette.expenseText,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          },
                        ),
                        if (state.hasMore) ...[
                          const SizedBox(height: AppSpacing.s16),
                          BlocSelector<AccountDetailsBloc, AccountDetailsState,
                              bool>(
                            selector: (s) =>
                                s is AccountDetailsLoaded && s.isLoadingMore,
                            builder: (context, isLoadingMore) => Center(
                              child: OutlinedButton(
                                onPressed: isLoadingMore ? null : onLoadMore,
                                style: OutlinedButton.styleFrom(
                                  minimumSize:
                                      const Size(0, AppSpacing.minTouchTarget),
                                  shape: const StadiumBorder(),
                                ),
                                child: isLoadingMore
                                    ? const SizedBox(
                                        width: AppSpacing.iconSm,
                                        height: AppSpacing.iconSm,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text('transactions.load_more'.tr()),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (topInset > 0) StatusBarFadeOverlay(topInset: topInset),
      ],
      ),
    );
  }

  static List<(String, List<AccountTransactionRecord>)> _groupByMonth(
    List<AccountTransactionRecord> records,
  ) {
    final formatter = DateFormat.yMMMM();
    final grouped = <String, List<AccountTransactionRecord>>{};
    for (final tx in records) {
      final key = formatter.format(tx.date.toLocal());
      grouped.putIfAbsent(key, () => <AccountTransactionRecord>[]).add(tx);
    }
    return [
      for (final entry in grouped.entries) (entry.key, entry.value),
    ];
  }
}
