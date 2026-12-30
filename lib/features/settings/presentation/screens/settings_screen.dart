import 'package:amberfly/core/constants/route_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/features/settings/presentation/widgets/settings_content.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _openRoute(BuildContext context, String route) async {
    await context.push(route);
    if (!context.mounted) return;
    context.read<SettingsBloc>().add(const SettingsEvent.refreshed());
  }

  Future<void> _showUpdateAvailableDialog(
    BuildContext context, {
    required String currentVersion,
    required String latestVersion,
    required String releaseUrl,
  }) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('settings.update_available_title'.tr()),
        content: Text(
          'settings.update_available_message'.tr(
            namedArgs: <String, String>{
              'current': currentVersion,
              'latest': latestVersion,
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text('settings.update_later'.tr()),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context
                  .read<SettingsBloc>()
                  .add(SettingsEvent.openExternalUrlRequested(releaseUrl));
            },
            icon: const Icon(Icons.open_in_new_rounded, size: AppSpacing.iconSm),
            label: Text('settings.update_open_download'.tr()),
          ),
        ],
      ),
    );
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
          child: ScrollingPageHeader(title: 'settings.title'.tr()),
        ),
      ],
    );

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocConsumer<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) {
          if (current is! SettingsLoaded) return false;
          if (previous is! SettingsLoaded) {
            return current.feedbackKey != null ||
                current.errorMessage != null ||
                (current.updateInfo?.hasUpdate ?? false);
          }
          return current.feedbackKey != previous.feedbackKey ||
              current.errorMessage != previous.errorMessage ||
              current.updateCheckSeq != previous.updateCheckSeq;
        },
        listener: (context, state) {
          if (state is! SettingsLoaded) return;
          final messenger = ScaffoldMessenger.of(context);
          if (state.errorMessage != null) {
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.errorMessage!)));
            return;
          }
          final update = state.updateInfo;
          if (update != null && update.hasUpdate) {
            _showUpdateAvailableDialog(
              context,
              currentVersion: update.currentVersion,
              latestVersion: update.latestVersion,
              releaseUrl: update.releaseUrl,
            );
            return;
          }
          if (state.feedbackKey != null) {
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.feedbackKey!.tr())));
          }
        },
        builder: (context, state) => switch (state) {
          SettingsInitial() || SettingsLoading() => SafeArea(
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
          SettingsError(:final message) => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: ErrorStateView(
                      title: 'common.error_title'.tr(),
                      message: message,
                      retryLabel: 'common.retry'.tr(),
                      onRetry: () => context.read<SettingsBloc>().add(const SettingsEvent.started()),
                    ),
                  ),
                ],
              ),
            ),
          SettingsLoaded(:final settings, :final isSaving, :final isCheckingUpdate) => AmberflyRefreshHost(
              topInset: topInset,
              onRefresh: () async {
                context.read<SettingsBloc>().add(const SettingsEvent.refreshed());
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
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontal,
                          AppSpacing.s12,
                          AppSpacing.screenHorizontal,
                          bottomInset + AppSpacing.s24,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: SettingsContent(
                            settings: settings,
                            isSaving: isSaving,
                            isCheckingUpdate: isCheckingUpdate,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            onOpenConnection: () => _openRoute(context, RouteConstants.settingsConnection),
                            onOpenSyncQueue: () => _openRoute(context, RouteConstants.settingsSyncQueue),
                            onOpenBackup: () => _openRoute(context, RouteConstants.settingsBackup),
                            onHideBalancesChanged: (hide) => context
                                .read<SettingsBloc>()
                                .add(SettingsEvent.hideBalancesToggled(hide)),
                            onThemeModeChanged: (mode) => context
                                .read<SettingsBloc>()
                                .add(SettingsEvent.themeModeChanged(mode)),
                            onThemePresetChanged: (presetId) => context
                                .read<SettingsBloc>()
                                .add(SettingsEvent.themePresetChanged(presetId)),
                            onOpenPalette: () =>
                                _openRoute(context, RouteConstants.settingsPalette),
                            onInsecureHttpChanged: (allow) => context
                                .read<SettingsBloc>()
                                .add(SettingsEvent.insecureHttpToggled(allow)),
                            onCheckForUpdate: () => context
                                .read<SettingsBloc>()
                                .add(const SettingsEvent.checkForUpdateRequested()),
                          ),
                        ),
                      ),
                    ],
                  ),
                  StatusBarFadeOverlay(topInset: topInset),
                ],
              ),
            ),
        },
      ),
    );
  }
}
