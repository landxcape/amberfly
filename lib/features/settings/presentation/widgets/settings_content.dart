import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/features/settings/domain/entities/settings_entity.dart';
import 'package:amberfly/features/settings/presentation/widgets/settings_section_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Stateless display body for [SettingsScreen]; receives all state and callbacks from parent.
class SettingsContent extends StatelessWidget {
  const SettingsContent({
    super.key,
    required this.settings,
    this.isSaving = false,
    this.isCheckingUpdate = false,
    this.includeNavigationSections = true,
    this.leadingChildren = const <Widget>[],
    this.shrinkWrap = false,
    this.physics,
    this.padding,
    required this.onOpenConnection,
    required this.onOpenSyncQueue,
    required this.onOpenBackup,
    ValueChanged<bool>? onHideBalancesChanged,
    ValueChanged<bool>? onToggleHideBalances,
    required this.onThemeModeChanged,
    this.onThemePresetChanged,
    this.onOpenPalette,
    ValueChanged<bool>? onInsecureHttpChanged,
    ValueChanged<bool>? onToggleInsecureHttp,
    this.onCheckForUpdate,
    this.onRateOnPlayStore,
  })  : _onHideBalances = onHideBalancesChanged ?? onToggleHideBalances,
        _onInsecureHttp = onInsecureHttpChanged ?? onToggleInsecureHttp;

  final SettingsEntity settings;
  final bool isSaving;
  final bool isCheckingUpdate;
  final bool includeNavigationSections;
  final List<Widget> leadingChildren;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final VoidCallback onOpenConnection;
  final VoidCallback onOpenSyncQueue;
  final VoidCallback onOpenBackup;
  final ValueChanged<bool>? _onHideBalances;
  final ValueChanged<String> onThemeModeChanged;
  final ValueChanged<String>? onThemePresetChanged;
  final VoidCallback? onOpenPalette;
  final ValueChanged<bool>? _onInsecureHttp;
  final VoidCallback? onCheckForUpdate;
  final VoidCallback? onRateOnPlayStore;

  void onHideBalancesChanged(bool value) => _onHideBalances?.call(value);
  void onInsecureHttpChanged(bool value) => _onInsecureHttp?.call(value);

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final connectionSubtitle = settings.isConfigured && settings.serverUrl != null
        ? '${'connection.connected_status'.tr()} • ${settings.serverUrl}'
        : 'settings.not_configured'.tr();
    final serverConnectionSubtitle =
        settings.isConfigured && settings.serverUrl != null
            ? '${settings.serverUrl}${settings.allowInsecureHttp ? ' · HTTP' : ''}'
            : 'settings.not_configured'.tr();

    final contentPadding = padding ??
        const EdgeInsets.fromLTRB(
          AppSpacing.screenHorizontal,
          AppSpacing.s12,
          AppSpacing.screenHorizontal,
          AppSpacing.floatingDockClearance,
        );

    final sections = <Widget>[
      ...leadingChildren,
      if (includeNavigationSections) ...[
        SettingsSectionCard(
          title: 'settings.connection_section'.tr(),
          children: [
            SettingsActionTile(
              icon: settings.isConfigured
                  ? Icons.cloud_done_outlined
                  : Icons.cloud_off_outlined,
              iconColor: settings.isConfigured
                  ? palette.incomeText
                  : palette.textSecondary,
              title: 'settings.connection_item'.tr(),
              subtitle: connectionSubtitle,
              trailing: Icon(
                Icons.chevron_right_rounded,
                size: AppSpacing.iconMd,
                color: palette.textSecondary,
              ),
              onTap: onOpenConnection,
            ),
            _SwitchTile(
              icon: Icons.warning_amber_rounded,
              iconColor: settings.allowInsecureHttp
                  ? palette.pendingText
                  : palette.textSecondary,
              title: 'connection.insecure_http_label'.tr(),
              subtitle: 'connection.insecure_http_warning'.tr(),
              subtitleColor: palette.pendingText,
              value: settings.allowInsecureHttp,
              onChanged: isSaving ? null : onInsecureHttpChanged,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s24),
        SettingsSectionCard(
          title: 'settings.sync_section'.tr(),
          children: [
            SettingsActionTile(
              icon: Icons.sync_rounded,
              title: 'settings.sync_queue_item'.tr(),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (settings.failedSyncCount > 0) ...[
                    _CountBadge(
                      label: 'sync.pill_failed'.tr(
                        namedArgs: {'count': '${settings.failedSyncCount}'},
                      ),
                      foreground: palette.expenseText,
                      background: palette.expenseBg,
                    ),
                    const SizedBox(width: AppSpacing.s6),
                  ],
                  if (settings.pendingSyncCount > 0) ...[
                    _CountBadge(
                      label: 'sync.pill_pending'.tr(
                        namedArgs: {'count': '${settings.pendingSyncCount}'},
                      ),
                      foreground: palette.pendingText,
                      background: palette.pendingBg,
                    ),
                    const SizedBox(width: AppSpacing.s6),
                  ],
                  Icon(
                    Icons.chevron_right_rounded,
                    size: AppSpacing.iconMd,
                    color: palette.textSecondary,
                  ),
                ],
              ),
              onTap: onOpenSyncQueue,
            ),
            SettingsActionTile(
              icon: Icons.download_rounded,
              title: 'settings.backup_item'.tr(),
              trailing: Icon(
                Icons.chevron_right_rounded,
                size: AppSpacing.iconMd,
                color: palette.textSecondary,
              ),
              onTap: onOpenBackup,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s24),
      ],
      SettingsSectionCard(
        title: 'settings.preferences_section'.tr(),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _IconBadge(
                      icon: Icons.brightness_6_outlined,
                      color: palette.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Text(
                        'settings.theme_label'.tr(),
                        style: textTheme.bodyLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.s12),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment<String>(
                        value: 'system',
                        label: Text(
                          'settings.theme_system'.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      ButtonSegment<String>(
                        value: 'light',
                        label: Text(
                          'settings.theme_light'.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      ButtonSegment<String>(
                        value: 'dark',
                        label: Text(
                          'settings.theme_dark'.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                    selected: <String>{settings.themeMode},
                    onSelectionChanged: isSaving
                        ? null
                        : (selected) {
                            if (selected.isNotEmpty) {
                              onThemeModeChanged(selected.first);
                            }
                          },
                  ),
                ),
              ],
            ),
          ),
          _PaletteSummaryRow(
            presetId: settings.themePreset,
            customPaletteJson: settings.customPaletteJson,
            onTap: isSaving ? null : onOpenPalette,
          ),
          _SwitchTile(
            icon: settings.hideBalances
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            title: 'settings.hide_balances_label'.tr(),
            value: settings.hideBalances,
            onChanged: isSaving ? null : onHideBalancesChanged,
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.s24),
      if (!includeNavigationSections) ...[
        SettingsSectionCard(
          title: 'more.server_section'.tr(),
          children: [
            SettingsActionTile(
              icon: settings.isConfigured
                  ? Icons.cloud_done_outlined
                  : Icons.cloud_off_outlined,
              iconColor: settings.isConfigured
                  ? palette.incomeText
                  : palette.textSecondary,
              title: 'settings.connection_item'.tr(),
              subtitle: serverConnectionSubtitle,
              trailing: Icon(
                Icons.chevron_right_rounded,
                size: AppSpacing.iconMd,
                color: palette.textSecondary,
              ),
              onTap: onOpenConnection,
            ),
            SettingsInfoRow(
              label: 'settings.server_version_label'.tr(),
              value: settings.serverVersion ?? 'settings.not_configured'.tr(),
            ),
            SettingsInfoRow(
              label: 'settings.primary_currency_label'.tr(),
              value:
                  '${settings.primaryCurrencyCode} (${settings.primaryCurrencySymbol})',
            ),
          ],
        ),
        if (onCheckForUpdate != null || onRateOnPlayStore != null) ...[
          const SizedBox(height: AppSpacing.s24),
          SettingsSectionCard(
            title: 'more.about_section'.tr(),
            children: [
              if (onCheckForUpdate != null)
                _buildCheckUpdatesTile(palette),
              if (onRateOnPlayStore != null)
                _buildRateTile(palette),
            ],
          ),
        ],
      ] else
        SettingsSectionCard(
          title: 'settings.server_info_section'.tr(),
          children: [
            SettingsInfoRow(
              label: 'settings.server_version_label'.tr(),
              value: settings.serverVersion ?? 'settings.not_configured'.tr(),
            ),
            SettingsInfoRow(
              label: 'settings.primary_currency_label'.tr(),
              value:
                  '${settings.primaryCurrencyCode} (${settings.primaryCurrencySymbol})',
            ),
            SettingsInfoRow(
              label: 'settings.last_sync_label'.tr(),
              value: settings.lastSyncedAt != null
                  ? _formatTimestamp(settings.lastSyncedAt!)
                  : 'settings.never_synced'.tr(),
            ),
            SettingsInfoRow(
              label: 'settings.app_version_label'.tr(),
              value: settings.appVersion,
            ),
            if (onCheckForUpdate != null) _buildCheckUpdatesTile(palette),
            if (onRateOnPlayStore != null) _buildRateTile(palette),
          ],
        ),
    ];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: shrinkWrap
            ? Padding(
                padding: contentPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: sections,
                ),
              )
            : ListView(
                physics: physics ?? const AlwaysScrollableScrollPhysics(),
                padding: contentPadding,
                children: sections,
              ),
      ),
    );
  }

  SettingsActionTile _buildCheckUpdatesTile(AmberflyThemeExtension palette) {
    return SettingsActionTile(
      icon: Icons.system_update_outlined,
      title: 'settings.check_updates_label'.tr(),
      subtitle: isCheckingUpdate
          ? 'settings.checking_updates'.tr()
          : 'settings.installed_version'.tr(
              namedArgs: {'version': settings.appVersion},
            ),
      trailing: isCheckingUpdate
          ? const SizedBox(
              width: AppSpacing.iconSm,
              height: AppSpacing.iconSm,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(
              Icons.chevron_right_rounded,
              size: AppSpacing.iconMd,
              color: palette.textSecondary,
            ),
      onTap: isCheckingUpdate ? null : onCheckForUpdate,
    );
  }

  SettingsActionTile _buildRateTile(AmberflyThemeExtension palette) {
    return SettingsActionTile(
      icon: Icons.star_outline_rounded,
      title: 'settings.rate_on_play_label'.tr(),
      subtitle: 'settings.rate_on_play_subtitle'.tr(),
      trailing: Icon(
        Icons.open_in_new_rounded,
        size: AppSpacing.iconSm,
        color: palette.textSecondary,
      ),
      onTap: onRateOnPlayStore,
    );
  }

  String _formatTimestamp(DateTime dt) {
    final local = dt.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.icon,
    required this.color,
  });

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    return Container(
      width: AppSpacing.iconBadgeSize,
      height: AppSpacing.iconBadgeSize,
      decoration: ShapeDecoration(
        color: palette.raisedSurface,
        shape: const RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
        ),
      ),
      child: Icon(
        icon,
        size: AppSpacing.iconSm,
        color: color,
      ),
    );
  }
}

class _PaletteSummaryRow extends StatelessWidget {
  const _PaletteSummaryRow({
    required this.presetId,
    required this.customPaletteJson,
    required this.onTap,
  });

  final String presetId;
  final String? customPaletteJson;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final brightness = Theme.of(context).brightness;
    final textTheme = Theme.of(context).textTheme;
    final preset = AppColors.presetById(
      presetId,
      customPalette: CustomPaletteSpec.tryDecode(customPaletteJson),
    );
    final displayName = preset.id == AppColors.customPresetId
        ? 'settings.palette_custom_name'.tr()
        : preset.name;
    final primary = preset.accentFor(brightness);
    final secondary = preset.isDuo ? preset.secondaryFor(brightness) : null;

    return Semantics(
      button: true,
      label: '${'settings.palette_label'.tr()}: $displayName',
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
            child: Row(
              children: [
                _IconBadge(
                  icon: Icons.palette_outlined,
                  color: palette.textSecondary,
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'settings.palette_label'.tr(),
                        style: textTheme.bodyLarge,
                      ),
                      Text(
                        displayName,
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
                SizedBox(
                  width: 44,
                  height: AppSpacing.s24,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      shape: RoundedSuperellipseBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(AppRadius.r8),
                        ),
                        side: BorderSide(
                          color: palette.border,
                          width: AppSpacing.hairlineBorder,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.s2),
                      child: ClipPath(
                        clipper: const ShapeBorderClipper(
                          shape: RoundedSuperellipseBorder(
                            borderRadius: BorderRadius.all(Radius.circular(6)),
                          ),
                        ),
                        child: secondary == null
                            ? ColoredBox(color: primary)
                            : CustomPaint(
                                painter: _DuoSwatchPainter(
                                  primary: primary,
                                  secondary: secondary,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s4),
                Icon(
                  Icons.chevron_right_rounded,
                  size: AppSpacing.iconMd,
                  color: palette.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DuoSwatchPainter extends CustomPainter {
  const _DuoSwatchPainter({
    required this.primary,
    required this.secondary,
  });

  final Color primary;
  final Color secondary;

  @override
  void paint(Canvas canvas, Size size) {
    final full = Offset.zero & size;
    canvas.drawRect(full, Paint()..color = primary);
    final path = Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = secondary);
  }

  @override
  bool shouldRepaint(covariant _DuoSwatchPainter oldDelegate) =>
      oldDelegate.primary != primary || oldDelegate.secondary != secondary;
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.subtitleColor,
    this.iconColor,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? subtitleColor;
  final Color? iconColor;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return MergeSemantics(
      child: Semantics(
        toggled: value,
        enabled: onChanged != null,
        child: InkWell(
          onTap: onChanged == null ? null : () => onChanged!(!value),
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s12),
              child: Row(
                children: [
                  _IconBadge(
                    icon: icon,
                    color: iconColor ?? palette.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(title, style: textTheme.bodyLarge),
                        if (subtitle != null && subtitle!.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.s2),
                          Text(
                            subtitle!,
                            style: textTheme.bodySmall
                                ?.copyWith(color: subtitleColor),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  ExcludeSemantics(
                    child: Switch(
                      value: value,
                      onChanged: onChanged,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({
    required this.label,
    required this.foreground,
    required this.background,
  });

  final String label;
  final Color foreground;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: background,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s8,
          vertical: AppSpacing.s4,
        ),
        child: Text(
          label,
          style: AppTextTheme.tabular(
            textTheme.labelSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ) ??
                const TextStyle(),
          ),
        ),
      ),
    );
  }
}
