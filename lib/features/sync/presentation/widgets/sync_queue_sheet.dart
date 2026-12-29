import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_queue_content.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SyncQueueSheet extends StatelessWidget {
  const SyncQueueSheet({super.key});

  static Future<void> show(
    BuildContext context, {
    SyncBloc? bloc,
  }) {
    final resolvedBloc = bloc ?? context.read<SyncBloc>();
    resolvedBloc.add(const SyncEvent.refreshRequested());

    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider<SyncBloc>.value(
        value: resolvedBloc,
        child: const SyncQueueSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FloatingGrainSheet(
      maxHeightFactor: 0.82,
      child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenHorizontal,
                  AppSpacing.s8,
                  AppSpacing.s8,
                  AppSpacing.s0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'sync.title'.tr(),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: 'common.close'.tr(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: BlocBuilder<SyncBloc, SyncState>(
                  builder: (context, state) => switch (state) {
                    SyncInitial() || SyncLoading() => Padding(
                        padding: const EdgeInsets.all(AppSpacing.s32),
                        child: DelayedLoadingView(semanticLabel: 'common.loading'.tr()),
                      ),
                    SyncError(:final error) => ErrorStateView(
                        title: 'common.error_title'.tr(),
                        message: error.displayMessage,
                        retryLabel: 'common.retry'.tr(),
                        onRetry: () => context.read<SyncBloc>().add(const SyncEvent.loadRequested()),
                      ),
                    SyncLoaded(:final status, :final items, :final lastResult, :final actionError) => SyncQueueContent(
                        status: status,
                        items: items,
                        lastResult: lastResult,
                        actionError: actionError,
                        bottomPadding: AppSpacing.s24,
                        shrinkWrap: true,
                        onSyncNow: () => context.read<SyncBloc>().add(const SyncEvent.syncRequested()),
                        onFullSync: () => context.read<SyncBloc>().add(const SyncEvent.fullSyncRequested()),
                        onRetryItem: (id) => context.read<SyncBloc>().add(SyncEvent.retryItemRequested(id)),
                        onDiscardItem: (id) => context.read<SyncBloc>().add(SyncEvent.discardItemRequested(id)),
                        onAcceptServer: (id) => context.read<SyncBloc>().add(SyncEvent.acceptServerRequested(id)),
                      ),
                  },
                ),
              ),
            ],
          ),
    );
  }
}
