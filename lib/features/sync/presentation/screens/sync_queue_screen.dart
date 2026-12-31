import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:amberfly/features/sync/presentation/widgets/sync_queue_content.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SyncQueueScreen extends StatefulWidget {
  const SyncQueueScreen({super.key});

  @override
  State<SyncQueueScreen> createState() => _SyncQueueScreenState();
}

class _SyncQueueScreenState extends State<SyncQueueScreen> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<SyncBloc>();
    if (bloc.state is SyncInitial) {
      bloc.add(const SyncEvent.loadRequested());
    } else {
      bloc.add(const SyncEvent.refreshRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final mediaPadding = MediaQuery.paddingOf(context);
    final topInset = mediaPadding.top;
    final bottomInset = mediaPadding.bottom;
    final header = Row(
      children: [
        const Padding(
          padding: EdgeInsets.only(left: AppSpacing.s4),
          child: BackButton(),
        ),
        Expanded(
          child: ScrollingPageHeader(title: 'sync.title'.tr()),
        ),
      ],
    );

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocBuilder<SyncBloc, SyncState>(
        builder: (context, state) => switch (state) {
          SyncInitial() || SyncLoading() => SafeArea(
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
          SyncError(:final error) => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: ErrorStateView(
                      title: 'common.error_title'.tr(),
                      message: error.displayMessage,
                      retryLabel: 'common.retry'.tr(),
                      onRetry: () => context.read<SyncBloc>().add(const SyncEvent.loadRequested()),
                    ),
                  ),
                ],
              ),
            ),
          SyncLoaded(:final status, :final items, :final lastResult, :final actionError) =>
            AmberflyRefreshHost(
              topInset: topInset,
              onRefresh: () async {
                final bloc = context.read<SyncBloc>();
                final next = bloc.stream.first.timeout(
                  const Duration(seconds: 5),
                  onTimeout: () => bloc.state,
                );
                bloc.add(const SyncEvent.refreshRequested());
                await next;
              },
              child: Stack(
                children: [
                  CustomScrollView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    slivers: [
                      if (topInset > 0) SliverTopInsetSpacer(topInset),
                      SliverToBoxAdapter(child: header),
                      SliverToBoxAdapter(
                        child: SyncQueueContent(
                          status: status,
                          items: items,
                          lastResult: lastResult,
                          actionError: actionError,
                          shrinkWrap: true,
                          bottomPadding: bottomInset + AppSpacing.s24,
                          onSyncNow: () => context.read<SyncBloc>().add(const SyncEvent.syncRequested()),
                          onFullSync: () => context.read<SyncBloc>().add(const SyncEvent.fullSyncRequested()),
                          onRetryItem: (id) => context.read<SyncBloc>().add(SyncEvent.retryItemRequested(id)),
                          onDiscardItem: (id) => context.read<SyncBloc>().add(SyncEvent.discardItemRequested(id)),
                          onAcceptServer: (id) => context.read<SyncBloc>().add(SyncEvent.acceptServerRequested(id)),
                        ),
                      ),
                    ],
                  ),
                  if (topInset > 0) StatusBarFadeOverlay(topInset: topInset),
                ],
              ),
            ),
        },
      ),
    );
  }
}
