import 'package:amberfly/core/constants/app_constants.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Shared helper for Play Store vs GitHub update checks and rating links.
class SettingsUpdateHelper {
  const SettingsUpdateHelper._();

  static const MethodChannel _systemChannel =
      MethodChannel(AppConstants.systemChannelName);

  static Future<String> getDistributionChannel() async {
    try {
      final channel = await _systemChannel.invokeMethod<String>(
        'getDistributionChannel',
      );
      if (channel == AppConstants.distributionPlay) {
        return AppConstants.distributionPlay;
      }
    } on PlatformException {
      // Fallback to github outside Android or in tests.
    } on MissingPluginException {
      // Fallback to github outside Android or in tests.
    }
    return AppConstants.distributionGithub;
  }

  static Future<void> openPlayStore(BuildContext context) async {
    try {
      await _systemChannel.invokeMethod<bool>('openPlayStore');
    } on PlatformException {
      if (!context.mounted) return;
      context.read<SettingsBloc>().add(
            const SettingsEvent.openExternalUrlRequested(
              AppConstants.playStoreUrl,
            ),
          );
    } on MissingPluginException {
      if (!context.mounted) return;
      context.read<SettingsBloc>().add(
            const SettingsEvent.openExternalUrlRequested(
              AppConstants.playStoreUrl,
            ),
          );
    }
  }

  static Future<void> handleCheckForUpdate(BuildContext context) async {
    final channel = await getDistributionChannel();
    if (!context.mounted) return;

    if (channel == AppConstants.distributionPlay) {
      await _checkPlayStoreUpdate(context);
      return;
    }

    await showFloatingGrainSheet<void>(
      context: context,
      builder: (sheetContext) => FloatingGrainSheet(
        maxHeightFactor: 0.78,
        padding: const EdgeInsets.only(bottom: AppSpacing.s12),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s24,
                  AppSpacing.s12,
                  AppSpacing.s24,
                  AppSpacing.s8,
                ),
                child: Text(
                  'settings.check_updates_label'.tr(),
                  style: Theme.of(sheetContext).textTheme.titleMedium,
                ),
              ),
              ListTile(
                leading: const Icon(Icons.shop_outlined),
                title: Text('settings.update_source_play'.tr()),
                subtitle: Text('settings.update_source_play_subtitle'.tr()),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  _checkPlayStoreUpdate(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.code_rounded),
                title: Text('settings.update_source_github'.tr()),
                subtitle: Text('settings.update_source_github_subtitle'.tr()),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  context
                      .read<SettingsBloc>()
                      .add(const SettingsEvent.checkForUpdateRequested());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<void> _checkPlayStoreUpdate(BuildContext context) async {
    String status = 'unavailable';
    try {
      final result = await _systemChannel.invokeMethod<String>(
        'checkPlayStoreUpdate',
      );
      if (result != null && result.isNotEmpty) {
        status = result;
      }
    } on PlatformException {
      status = 'unavailable';
    } on MissingPluginException {
      status = 'unavailable';
    }

    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    switch (status) {
      case 'update_started':
        return;
      case 'update_available':
        await openPlayStore(context);
        return;
      case 'up_to_date':
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              margin: dockClearedSnackBarMargin(context),
              content: Text('settings.update_up_to_date'.tr()),
            ),
          );
        return;
      default:
        await openPlayStore(context);
    }
  }

  static Future<void> showUpdateAvailableDialog(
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
}
