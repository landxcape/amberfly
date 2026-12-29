import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/period_utils.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_bloc.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_event.dart';
import 'package:amberfly/features/transactions/presentation/bloc/records_state.dart';
import 'package:amberfly/features/transactions/presentation/widgets/display_options_sheet.dart';
import 'package:amberfly/features/transactions/presentation/widgets/home_sections.dart';
import 'package:amberfly/features/transactions/presentation/widgets/record_detail_sheet.dart';
import 'package:amberfly/shared/widgets/month_picker_sheet.dart';
import 'package:amberfly/shared/widgets/privacy_preferences_scope.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:amberfly/shared/widgets/sync_refresh_listener.dart';
import 'package:amberfly/shared/widgets/sync_refresh_scope.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Tab 1 — `Records` (MyMoney-inspired primary ledger).
/// Pinned `< Period >` + Display Options + `EXPENSE | INCOME | TOTAL` summary bar
/// (with optional cumulative `Carry over` row), date-grouped category-first rows
/// with keyset pagination, and frosted `RecordDetailSheet` with Undo SnackBar.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.syncStatusPill,
    this.onEditTransaction,
    this.onDuplicateTransaction,
    this.onNewTransaction,
    this.onOpenLedger,
    this.onOpenAccounts,
    this.onLedgerChanged,
  });

  final Widget? syncStatusPill;
  final Future<void> Function(String localId)? onEditTransaction;
  final Future<void> Function(String localId)? onDuplicateTransaction;
  final Future<void> Function()? onNewTransaction;
  final VoidCallback? onOpenLedger;
  final VoidCallback? onOpenAccounts;
  final VoidCallback? onLedgerChanged;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RecordsBloc>(
      create: (_) => sl<RecordsBloc>()..add(const RecordsStarted()),
      child: _HomeView(
        syncStatusPill: syncStatusPill,
        onEditTransaction: onEditTransaction,
        onDuplicateTransaction: onDuplicateTransaction,
        onNewTransaction: onNewTransaction,
        onLedgerChanged: onLedgerChanged,
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView({
    this.syncStatusPill,
    this.onEditTransaction,
    this.onDuplicateTransaction,
    this.onNewTransaction,
    this.onLedgerChanged,
  });

  final Widget? syncStatusPill;
  final Future<void> Function(String localId)? onEditTransaction;
  final Future<void> Function(String localId)? onDuplicateTransaction;
  final Future<void> Function()? onNewTransaction;
  final VoidCallback? onLedgerChanged;

  Future<void> _openDisplayOptions(
    BuildContext context,
    RecordsLoaded loaded,
  ) async {
    final result = await DisplayOptionsSheet.show(
      context,
      mode: loaded.period.mode,
      showTotal: loaded.showTotal,
      carryOver: loaded.carryOver,
    );
    if (result == null || !context.mounted) return;
    context.read<RecordsBloc>().add(
          RecordsDisplayOptionsChanged(
            mode: result.mode,
            showTotal: result.showTotal,
            carryOver: result.carryOver,
          ),
        );
  }

  Future<void> _pickPeriod(BuildContext context, RecordsLoaded loaded) async {
    final now = DateTime.now();
    final safeInitial =
        loaded.period.anchor.isAfter(now) ? now : loaded.period.anchor;
    final DateTime? picked = loaded.period.mode == PeriodMode.daily
        ? await showDatePicker(
            context: context,
            initialDate: safeInitial,
            firstDate: DateTime(2000),
            lastDate: now,
          )
        : await MonthPickerSheet.show(
            context,
            initialDate: safeInitial,
            yearOnly: loaded.period.mode == PeriodMode.yearly,
          );
    if (picked == null || !context.mounted) return;
    final nextMode =
        loaded.period.canShift ? loaded.period.mode : PeriodMode.monthly;
    context.read<RecordsBloc>().add(
          RecordsPeriodSelected(PeriodRange.forMode(nextMode, picked)),
        );
  }

  Future<void> _openEditor(
    BuildContext context, {
    String? transactionId,
    String? duplicateFromId,
  }) async {
    if (duplicateFromId != null) {
      if (onDuplicateTransaction != null) {
        await onDuplicateTransaction!(duplicateFromId);
      } else {
        await context.push<void>(
          RouteConstants.transactionDuplicatePath(duplicateFromId),
        );
      }
    } else if (transactionId != null) {
      if (onEditTransaction != null) {
        await onEditTransaction!(transactionId);
      } else {
        await context.push<void>(
          RouteConstants.transactionEditPath(transactionId),
        );
      }
    } else {
      if (onNewTransaction != null) {
        await onNewTransaction!();
      } else {
        await context.push<void>(RouteConstants.transactionNew);
      }
    }
    if (context.mounted) {
      context.read<RecordsBloc>().add(const RecordsRefreshed());
      onLedgerChanged?.call();
    }
  }

  Future<void> _openSearch(BuildContext context) async {
    await context.push<void>(RouteConstants.search);
    if (context.mounted) {
      context.read<RecordsBloc>().add(const RecordsRefreshed());
      onLedgerChanged?.call();
    }
  }

  Future<void> _onRowTap(BuildContext context, TransactionEntity tx) async {
    final action = await RecordDetailSheet.show(
      context,
      transaction: tx,
      obscured: PrivacyPreferencesScope.isHiddenOf(context),
    );
    if (action == null || !context.mounted) return;

    switch (action) {
      case RecordDetailAction.edit:
        await _openEditor(context, transactionId: tx.localId);
      case RecordDetailAction.duplicate:
        await _openEditor(context, duplicateFromId: tx.localId);
      case RecordDetailAction.delete:
        context.read<RecordsBloc>().add(RecordsDeleteRequested(tx.localId));
    }
  }

  void _handleEffect(BuildContext context, RecordsEffect effect) {
    final messenger = ScaffoldMessenger.of(context);
    final bloc = context.read<RecordsBloc>();

    switch (effect) {
      case RecordsDeleted(:final localId):
        onLedgerChanged?.call();
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              margin: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal,
                AppSpacing.s0,
                AppSpacing.screenHorizontal,
                MediaQuery.paddingOf(context).bottom +
                    AppSpacing.floatingSnackBarBottomMargin,
              ),
              content: Text('transactions.deleted_local'.tr()),
              duration: AppMotion.undoDuration,
              action: SnackBarAction(
                label: 'common.undo'.tr(),
                onPressed: () => bloc.add(RecordsRestoreRequested(localId)),
              ),
            ),
          );
      case RecordsRestored():
        onLedgerChanged?.call();
      case RecordsActionFailed(:final error):
        messenger.showSnackBar(
          SnackBar(
            content: Text(error.displayMessage),
            duration: AppMotion.snackDuration,
          ),
        );
    }
    bloc.add(const RecordsEffectCleared());
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final hideBalances = PrivacyPreferencesScope.isHiddenOf(context);
    Widget buildHeader({VoidCallback? onDisplayOptionsTap}) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.floatingHeaderTopMargin,
        AppSpacing.s4,
        AppSpacing.s0,
      ),
      child: SizedBox(
        height: AppSpacing.floatingHeaderHeight,
        child: Row(
          children: [
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Semantics(
                      header: true,
                      child: Text(
                        'common.app_name'.tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleLarge?.copyWith(
                          color: palette.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  ?syncStatusPill,
                ],
              ),
            ),
            IconButton(
              onPressed: () => PrivacyPreferencesScope.toggle(context),
              tooltip: hideBalances
                  ? 'transactions.show_balances'.tr()
                  : 'transactions.hide_balances'.tr(),
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minTouchTarget,
                minHeight: AppSpacing.minTouchTarget,
              ),
              icon: Icon(
                hideBalances
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: AppSpacing.iconSm,
                color: palette.textSecondary,
              ),
            ),
            if (onDisplayOptionsTap != null)
              IconButton(
                onPressed: onDisplayOptionsTap,
                tooltip: 'transactions.display_options'.tr(),
                constraints: const BoxConstraints(
                  minWidth: AppSpacing.minTouchTarget,
                  minHeight: AppSpacing.minTouchTarget,
                ),
                icon: Icon(
                  Icons.tune_rounded,
                  size: AppSpacing.iconSm,
                  color: palette.accentText,
                ),
              ),
            IconButton(
              onPressed: () => _openSearch(context),
              tooltip: 'common.search'.tr(),
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minTouchTarget,
                minHeight: AppSpacing.minTouchTarget,
              ),
              icon: Icon(
                Icons.search_rounded,
                color: palette.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );

    return SyncRefreshListener(
      onSynced: () =>
          context.read<RecordsBloc>().add(const RecordsRefreshed()),
      child: Scaffold(
        body: BlocConsumer<RecordsBloc, RecordsState>(
            listenWhen: (previous, current) {
              if (current is! RecordsLoaded || current.effect == null) {
                return false;
              }
              if (previous is! RecordsLoaded) return true;
              return previous.effect != current.effect;
            },
            listener: (context, state) {
              if (state is RecordsLoaded && state.effect != null) {
                _handleEffect(context, state.effect!);
              }
            },
            buildWhen: (previous, current) {
              if (previous.runtimeType != current.runtimeType) return true;
              if (previous is RecordsLoaded && current is RecordsLoaded) {
                return previous.period != current.period ||
                    previous.loadedPeriod != current.loadedPeriod ||
                    previous.swapDirection != current.swapDirection ||
                    previous.showTotal != current.showTotal ||
                    previous.carryOver != current.carryOver ||
                    previous.isLoadingMore != current.isLoadingMore ||
                    previous.summary != current.summary ||
                    previous.transactions != current.transactions ||
                    previous.hasMore != current.hasMore ||
                    previous.periodExpenseMinor !=
                        current.periodExpenseMinor ||
                    previous.periodIncomeMinor != current.periodIncomeMinor ||
                    previous.carryOverMinor != current.carryOverMinor;
              }
              return previous != current;
            },
            builder: (context, state) {
              return switch (state) {
                RecordsInitial() || RecordsLoading() => SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        buildHeader(),
                        Expanded(
                          child: DelayedLoadingView(
                            semanticLabel: 'common.loading'.tr(),
                          ),
                        ),
                      ],
                    ),
                  ),
                RecordsFailure(:final error) => SafeArea(
                    bottom: false,
                    child: Column(
                      children: [
                        buildHeader(),
                        Expanded(
                          child: ErrorStateView(
                            title: 'common.error_title'.tr(),
                            message: error.displayMessage,
                            retryLabel: 'common.retry'.tr(),
                            onRetry: () => context
                                .read<RecordsBloc>()
                                .add(const RecordsRefreshed()),
                          ),
                        ),
                      ],
                    ),
                  ),
                RecordsLoaded() => RecordsContent(
                    header: buildHeader(
                      onDisplayOptionsTap: () =>
                          _openDisplayOptions(context, state),
                    ),
                    summary: state.summary,
                    period: state.period,
                    loadedPeriod: state.loadedPeriod,
                    swapDirection: state.swapDirection,
                    periodExpenseMinor: state.periodExpenseMinor,
                    periodIncomeMinor: state.periodIncomeMinor,
                    carryOverMinor: state.carryOverMinor,
                    showTotal: state.showTotal,
                    carryOver: state.carryOver,
                    hideBalances: hideBalances,
                    transactions: state.transactions,
                    hasMore: state.hasMore,
                    isLoadingMore: state.isLoadingMore,
                    onPreviousPeriod: () => context
                        .read<RecordsBloc>()
                        .add(const RecordsPeriodShifted(-1)),
                    onNextPeriod: () => context
                        .read<RecordsBloc>()
                        .add(const RecordsPeriodShifted(1)),
                    onPeriodTap: () => _pickPeriod(context, state),
                    onJumpToCurrent: () => context
                        .read<RecordsBloc>()
                        .add(const RecordsJumpToCurrentRequested()),
                    onOpenDisplayOptions: () =>
                        _openDisplayOptions(context, state),
                    onRefresh: () async {
                      SyncRefreshScope.requestSyncOf(context);
                      final bloc = context.read<RecordsBloc>();
                      final done = bloc.stream
                          .firstWhere(
                            (s) => s is! RecordsLoaded || !s.isRefreshing,
                          )
                          .timeout(
                            const Duration(seconds: 5),
                            onTimeout: () => bloc.state,
                          );
                      bloc.add(const RecordsRefreshed());
                      await done;
                    },
                    onRowTap: (tx) => _onRowTap(context, tx),
                    onLoadMore: () => context
                        .read<RecordsBloc>()
                        .add(const RecordsLoadMoreRequested()),
                    onAddTransaction: () => _openEditor(context),
                  ),
              };
            },
        ),
      ),
    );
  }
}
