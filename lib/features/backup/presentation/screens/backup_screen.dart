import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_config.dart';
import 'package:amberfly/features/backup/domain/entities/csv_import_entity.dart';
import 'package:amberfly/features/backup/presentation/bloc/backup_bloc.dart';
import 'package:amberfly/features/backup/presentation/widgets/backup_action_card.dart';
import 'package:amberfly/features/backup/presentation/widgets/backup_csv_import_card.dart';
import 'package:amberfly/features/backup/presentation/widgets/backup_restore_card.dart';
import 'package:amberfly/features/backup/presentation/widgets/backup_summary_card.dart';
import 'package:amberfly/features/backup/presentation/widgets/csv_config_sheet.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  bool _isPreviewSheetOpen = false;

  Future<void> _confirmAndRestore(BuildContext context, String rawJson) async {
    final bloc = context.read<BackupBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('backup.restore_title'.tr()),
        content: Text('backup.restore_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('common.cancel'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text('common.confirm'.tr()),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      bloc.add(BackupEvent.restoreSnapshotSubmitted(rawJson));
    }
  }

  Future<void> _showCsvPreviewSheet(
    BuildContext context,
    CsvImportPreviewEntity preview,
  ) async {
    if (_isPreviewSheetOpen) return;
    _isPreviewSheetOpen = true;
    final bloc = context.read<BackupBloc>();

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      showDragHandle: false,
      builder: (sheetContext) => _CsvImportPreviewSheet(preview: preview),
    );

    _isPreviewSheetOpen = false;
    if (!mounted) return;
    if (confirmed ?? false) {
      bloc.add(const BackupEvent.csvImportConfirmed());
    } else {
      bloc.add(const BackupEvent.csvImportCancelled());
    }
  }

  Future<void> _showCsvConfigSheet(
    BuildContext context,
    CsvImportConfig? currentConfig,
  ) async {
    final bloc = context.read<BackupBloc>();
    final updated = await showModalBottomSheet<CsvImportConfig>(
      context: context,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      showDragHandle: false,
      builder: (sheetContext) => CsvConfigSheet(
        initialConfig: currentConfig ?? CsvImportConfig.standardFirefly(),
      ),
    );
    if (!mounted || updated == null) return;
    bloc.add(BackupEvent.csvConfigSaved(updated));
  }

  void _showSnackBar(
    BuildContext context,
    String message, {
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), action: action));
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final hairline = palette.border.withValues(alpha: 0.45);
    final header = Row(
      children: [
        const Padding(
          padding: EdgeInsets.only(left: AppSpacing.s4),
          child: BackButton(),
        ),
        Expanded(
          child: ScrollingPageHeader(title: 'backup.title'.tr()),
        ),
      ],
    );

    return Scaffold(
      extendBody: true,
      backgroundColor: palette.bg,
      body: BlocConsumer<BackupBloc, BackupState>(
        listenWhen: (previous, current) {
          final prevEffect = previous is BackupLoaded ? previous.effect : null;
          final currEffect = current is BackupLoaded ? current.effect : null;
          return currEffect != null && currEffect != prevEffect;
        },
        listener: (context, state) {
          if (state is! BackupLoaded) return;
          final effect = state.effect;
          if (effect == null) return;

          switch (effect) {
            case BackupCsvPreviewReady(:final preview):
              if (!_isPreviewSheetOpen) {
                _showCsvPreviewSheet(context, preview);
              }
            case BackupExportSucceeded():
              _showSnackBar(context, 'backup.export_success'.tr());
              context.read<BackupBloc>().add(const BackupEvent.feedbackCleared());
            case BackupRestoreSucceeded(:final count):
              _showSnackBar(
                context,
                'backup.restore_success'.tr(
                  namedArgs: <String, String>{'count': count.toString()},
                ),
              );
              context.read<BackupBloc>().add(const BackupEvent.feedbackCleared());
            case BackupCsvImported(:final result):
              _showSnackBar(
                context,
                'backup.import_success'.tr(
                  namedArgs: <String, String>{
                    'inserted': result.insertedCount.toString(),
                    'updated': result.updatedCount.toString(),
                    'unchanged': result.unchangedCount.toString(),
                  },
                ),
              );
              context.read<BackupBloc>().add(const BackupEvent.feedbackCleared());
            case BackupCsvConfigSavedEffect():
              _showSnackBar(context, 'backup.import_config_saved'.tr());
              context.read<BackupBloc>().add(const BackupEvent.feedbackCleared());
            case BackupFailed(:final message):
              final isMissingCols =
                  message.contains('Missing required CSV column');
              _showSnackBar(
                context,
                message,
                action: isMissingCols
                    ? SnackBarAction(
                        label: 'backup.import_config_configure_action'.tr(),
                        onPressed: () =>
                            _showCsvConfigSheet(context, state.csvConfig),
                      )
                    : null,
              );
              context.read<BackupBloc>().add(const BackupEvent.feedbackCleared());
          }
        },
        buildWhen: (previous, current) {
          if (previous is BackupLoaded && current is BackupLoaded) {
            return previous.summary != current.summary ||
                previous.activity != current.activity;
          }
          return previous != current;
        },
        builder: (context, state) => switch (state) {
          BackupInitial() || BackupLoading() => SafeArea(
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
          BackupError(:final message) => SafeArea(
              bottom: false,
              child: Column(
                children: [
                  header,
                  Expanded(
                    child: ErrorStateView(
                      title: 'common.error_title'.tr(),
                      message: message,
                      retryLabel: 'common.retry'.tr(),
                      onRetry: () => context
                          .read<BackupBloc>()
                          .add(const BackupEvent.started()),
                    ),
                  ),
                ],
              ),
            ),
          BackupLoaded(:final summary, :final csvConfig, :final activity) => () {
              final isBusy = activity != BackupActivity.idle;
              final isCsvImportActive = activity == BackupActivity.previewingCsv ||
                  activity == BackupActivity.importingCsv;
              return Stack(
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
                          AppSpacing.s8,
                          AppSpacing.screenHorizontal,
                          bottomInset + AppSpacing.s32,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: AppSpacing.maxContentWidth,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  BackupSummaryCard(summary: summary),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: AppSpacing.s16,
                                    ),
                                    child: Divider(
                                      height: AppSpacing.hairlineBorder,
                                      indent: AppSpacing.s16,
                                      endIndent: AppSpacing.s16,
                                      color: hairline,
                                    ),
                                  ),
                                  BackupCsvImportCard(
                                    isLoading: isCsvImportActive,
                                    isDisabled: isBusy && !isCsvImportActive,
                                    activeConfigName: csvConfig?.name,
                                    onConfigurePressed: () =>
                                        _showCsvConfigSheet(context, csvConfig),
                                    onPreviewRequested: (rawCsv) =>
                                        context.read<BackupBloc>().add(
                                              BackupEvent.csvImportPreviewRequested(
                                                rawCsv,
                                              ),
                                            ),
                                    onPickError: (message) =>
                                        _showSnackBar(context, message),
                                  ),
                                  const SizedBox(height: AppSpacing.s16),
                                  BackupActionCard(
                                    icon: Icons.table_chart_outlined,
                                    title: 'backup.csv_title'.tr(),
                                    subtitle: 'backup.csv_subtitle'.tr(),
                                    actionLabel: 'backup.csv_action'.tr(),
                                    isLoading:
                                        activity == BackupActivity.exportingCsv,
                                    isDisabled: isBusy &&
                                        activity != BackupActivity.exportingCsv,
                                    onAction: () =>
                                        context.read<BackupBloc>().add(
                                              const BackupEvent.exportCsvPressed(),
                                            ),
                                  ),
                                  const SizedBox(height: AppSpacing.s16),
                                  BackupActionCard(
                                    icon: Icons.data_object_rounded,
                                    title: 'backup.snapshot_title'.tr(),
                                    subtitle: 'backup.snapshot_subtitle'.tr(),
                                    actionLabel: 'backup.snapshot_action'.tr(),
                                    isLoading: activity ==
                                        BackupActivity.exportingSnapshot,
                                    isDisabled: isBusy &&
                                        activity !=
                                            BackupActivity.exportingSnapshot,
                                    onAction: () =>
                                        context.read<BackupBloc>().add(
                                              const BackupEvent
                                                  .exportSnapshotPressed(),
                                            ),
                                  ),
                                  const SizedBox(height: AppSpacing.s16),
                                  BackupRestoreCard(
                                    isLoading:
                                        activity == BackupActivity.restoring,
                                    isDisabled: isBusy &&
                                        activity != BackupActivity.restoring,
                                    onRestoreRequested: (rawJson) =>
                                        _confirmAndRestore(context, rawJson),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  StatusBarFadeOverlay(topInset: topInset),
                ],
              );
            }(),
        },
      ),
    );
  }
}

class _CsvImportPreviewSheet extends StatelessWidget {
  const _CsvImportPreviewSheet({required this.preview});

  final CsvImportPreviewEntity preview;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    return FloatingGrainSheet(
      maxHeightFactor: 0.78,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s0,
        AppSpacing.screenHorizontal,
        AppSpacing.s16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.s16),
          Text(
            'backup.import_preview_title'.tr(),
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.s4),
              Text(
                'backup.import_cache_hint'.tr(
                  namedArgs: <String, String>{
                    'count': preview.cachedTransactionCount.toString(),
                  },
                ),
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.s12),
              Wrap(
                spacing: AppSpacing.s8,
                runSpacing: AppSpacing.s8,
                children: [
                  _CountChip(
                    label: 'backup.import_count_new'.tr(),
                    count: preview.newCount,
                    color: palette.incomeText,
                  ),
                  _CountChip(
                    label: 'backup.import_count_update'.tr(),
                    count: preview.updateCount,
                    color: palette.pendingText,
                  ),
                  _CountChip(
                    label: 'backup.import_count_unchanged'.tr(),
                    count: preview.unchangedCount,
                    color: palette.textSecondary,
                  ),
                  if (preview.skippedCount > 0)
                    _CountChip(
                      label: 'backup.import_count_skipped'.tr(),
                      count: preview.skippedCount,
                      color: palette.expenseText,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.s12),
              if (preview.sampleRows.isNotEmpty) ...[
                Flexible(
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      shape: RoundedSuperellipseBorder(
                        borderRadius: AppRadius.br12,
                        side: BorderSide(
                          color: palette.border.withValues(alpha: 0.45),
                          width: AppSpacing.hairlineBorder,
                        ),
                      ),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: preview.sampleRows.length,
                      separatorBuilder: (_, _) => Divider(
                        height: 1,
                        color: palette.border.withValues(alpha: 0.45),
                      ),
                      itemBuilder: (context, index) {
                        final row = preview.sampleRows[index];
                        final badgeColor = switch (row.action) {
                          CsvImportAction.insert => palette.incomeText,
                          CsvImportAction.update => palette.pendingText,
                          CsvImportAction.skipped => palette.expenseText,
                          CsvImportAction.unchanged => palette.textSecondary,
                        };
                        final badgeText = switch (row.action) {
                          CsvImportAction.insert => 'backup.import_tag_new'.tr(),
                          CsvImportAction.update => 'backup.import_tag_update'.tr(),
                          CsvImportAction.skipped => 'backup.import_tag_skip'.tr(),
                          CsvImportAction.unchanged => 'backup.import_tag_same'.tr(),
                        };
                        final typeLabel = switch (row.type) {
                          TransactionTypes.deposit => 'Income',
                          TransactionTypes.transfer => 'Transfer',
                          TransactionTypes.reconciliation => 'Reconciliation',
                          _ => 'Expense',
                        };
                        final amountColor = switch (row.type) {
                          TransactionTypes.deposit => palette.incomeText,
                          TransactionTypes.transfer => palette.transferText,
                          _ => palette.expenseText,
                        };
                        final formattedAmount = row.action == CsvImportAction.skipped
                            ? null
                            : MoneyUtils.formatTransaction(
                                row.amountMinor,
                                type: row.type,
                                currencyCode: row.currencyCode,
                                currencySymbol: row.currencySymbol,
                                decimalPlaces: row.currencyDecimalPlaces,
                              );
                        final categoryPart = (row.categoryName != null &&
                                row.categoryName!.trim().isNotEmpty)
                            ? ' · ${row.categoryName!.trim()}'
                            : '';
                        final metaLine =
                            '${DateFormat.yMMMd().add_jm().format(row.date.toLocal())} · $typeLabel$categoryPart';
                        final routeLine = (row.sourceName.isNotEmpty ||
                                row.destinationName.isNotEmpty)
                            ? '${row.sourceName} → ${row.destinationName}'
                            : null;
                        final showNotes = row.notes != null &&
                            row.notes!.trim().isNotEmpty &&
                            row.notes!.trim() != row.description.trim();

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.s12,
                            vertical: AppSpacing.s8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.s6,
                                      vertical: 2,
                                    ),
                                    decoration: ShapeDecoration(
                                      color: badgeColor.withValues(alpha: 0.14),
                                      shape: const RoundedSuperellipseBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(AppRadius.r8),
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      badgeText,
                                      style: textTheme.labelSmall?.copyWith(color: badgeColor),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.s8),
                                  Expanded(
                                    child: Text(
                                      row.description,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme.bodyMedium,
                                    ),
                                  ),
                                  if (formattedAmount != null) ...[
                                    const SizedBox(width: AppSpacing.s8),
                                    Text(
                                      row.type == TransactionTypes.transfer
                                          ? '⇄ $formattedAmount'
                                          : formattedAmount,
                                      style: textTheme.labelMedium?.copyWith(color: amountColor),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: AppSpacing.s4),
                              Text(
                                metaLine,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(color: palette.textSecondary),
                              ),
                              if (routeLine != null) ...[
                                const SizedBox(height: 2),
                                Text(
                                  routeLine,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodySmall,
                                ),
                              ],
                              if (showNotes) ...[
                                const SizedBox(height: 2),
                                Text(
                                  row.notes!.trim(),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: palette.textSecondary,
                                  ),
                                ),
                              ],
                              if (row.warning != null) ...[
                                const SizedBox(height: AppSpacing.s4),
                                Text(
                                  row.warning!,
                                  style: textTheme.labelSmall
                                      ?.copyWith(color: palette.expenseText),
                                ),
                              ],
                              if (row.changes.isNotEmpty) ...[
                                const SizedBox(height: AppSpacing.s4),
                                Text(
                                  row.changes.join('\n'),
                                  style: textTheme.labelSmall
                                      ?.copyWith(color: palette.pendingText),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.s12),
              ],
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: Text('common.cancel'.tr()),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: FilledButton(
                      onPressed: preview.actionableCount > 0
                          ? () => Navigator.of(context).pop(true)
                          : null,
                      child: Text(
                        'backup.import_confirm_action'.tr(
                          namedArgs: <String, String>{
                            'count': preview.actionableCount.toString(),
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
    );
  }
}

class _CountChip extends StatelessWidget {
  const _CountChip({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s6,
      ),
      decoration: ShapeDecoration(
        color: color.withValues(alpha: 0.12),
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
      ),
      child: Text(
        '$label: $count',
        style: textTheme.labelMedium?.copyWith(color: color),
      ),
    );
  }
}
