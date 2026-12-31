import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/di/injection_container.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_extras.dart';
import 'package:amberfly/features/transactions/presentation/bloc/record_detail_bloc.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:amberfly/shared/widgets/layout/sliver_floating_chrome.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Action chosen from [RecordDetailSheet].
enum RecordDetailAction { edit, duplicate, delete }

/// Frosted modal card shown when tapping a transaction row.
/// Displays semantic header, `Delete | Duplicate | Edit` actions,
/// account & category chips, full note, and sync badge/error.
class RecordDetailSheet extends StatelessWidget {
  const RecordDetailSheet({
    super.key,
    required this.transaction,
    this.obscured = false,
  });

  final TransactionEntity transaction;
  final bool obscured;

  static Future<RecordDetailAction?> show(
    BuildContext context, {
    required TransactionEntity transaction,
    bool obscured = false,
  }) {
    return showFloatingGrainSheet<RecordDetailAction>(
      context: context,
      builder: (_) {
        final journalId = transaction.transactionJournalId?.trim();
        final sheet = RecordDetailSheet(
          transaction: transaction,
          obscured: obscured,
        );
        if (journalId == null || journalId.isEmpty) {
          return sheet;
        }
        return BlocProvider<RecordDetailBloc>(
          create: (_) => sl<RecordDetailBloc>()
            ..add(RecordDetailExtrasRequested(journalId)),
          child: sheet,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final tx = transaction;

    final (typeLabel, headerColor, headerBg) = switch (tx.type) {
      TransactionTypes.deposit => (
          'transactions.type_deposit'.tr(),
          palette.incomeText,
          palette.incomeBg,
        ),
      TransactionTypes.transfer => (
          'transactions.type_transfer'.tr(),
          palette.transferText,
          palette.transferBg,
        ),
      _ => (
          'transactions.type_withdrawal'.tr(),
          palette.expenseText,
          palette.expenseBg,
        ),
    };

    final iconInfo = CategoryIconMap.resolve(
      tx.categoryName ?? tx.description,
      palette,
    );
    final dateText = DateFormat('MMM d, yyyy · EEEE').format(tx.date);

    final isPending = tx.syncState == SyncStates.pendingCreate ||
        tx.syncState == SyncStates.pendingUpdate ||
        tx.syncState == SyncStates.pendingDelete;
    final isFailed = tx.syncState == SyncStates.failed;

    final syncColor = isFailed
        ? palette.expenseText
        : (isPending ? palette.pendingText : palette.incomeText);
    final syncLabel = isFailed
        ? 'transactions.failed_badge'.tr()
        : (isPending
            ? 'transactions.pending_badge'.tr()
            : 'transactions.synced_badge'.tr());
    final syncIcon = isFailed
        ? Icons.error_outline_rounded
        : (isPending
            ? Icons.cloud_off_rounded
            : Icons.cloud_done_outlined);

    final accountChipText = tx.type == TransactionTypes.transfer
        ? '${tx.sourceName ?? '—'} → ${tx.destinationName ?? '—'}'
        : (tx.type == TransactionTypes.deposit
            ? (tx.destinationName ?? tx.sourceName)
            : (tx.sourceName ?? tx.destinationName));

    return FloatingGrainSheet(
      maxHeightFactor: 0.86,
      showHandle: false,
      child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Semantic header
              Container(
                padding: const EdgeInsets.all(AppSpacing.s20),
                decoration: ShapeDecoration(
                  color: headerBg.withValues(alpha: 0.36),
                  shape: const RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppRadius.r24),
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: AppSpacing.s40,
                          height: AppSpacing.s40,
                          decoration: ShapeDecoration(
                            color: iconInfo.color.withValues(alpha: 0.16),
                            shape: const RoundedSuperellipseBorder(
                              borderRadius: AppRadius.br12,
                            ),
                          ),
                          child: Icon(
                            iconInfo.icon,
                            size: AppSpacing.iconMd,
                            color: iconInfo.color,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                typeLabel.toUpperCase(),
                                style: textTheme.labelSmall?.copyWith(
                                  color: headerColor,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.s2),
                              Text(
                                dateText,
                                style: textTheme.bodySmall?.copyWith(
                                  color: palette.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          tooltip: 'common.close'.tr(),
                          constraints: const BoxConstraints(
                            minWidth: AppSpacing.minTouchTarget,
                            minHeight: AppSpacing.minTouchTarget,
                          ),
                          icon: Icon(
                            Icons.close_rounded,
                            color: palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: AmountText(
                        amountMinor: tx.amountMinor,
                        currencyCode: tx.currencyCode,
                        currencySymbol: tx.currencySymbol,
                        decimalPlaces: tx.currencyDecimalPlaces,
                        transactionType: tx.type,
                        obscured: obscured,
                        useSemanticColor: true,
                        style: textTheme.displaySmall,
                      ),
                    ),
                  ],
                ),
              ),
              // Details body
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.s20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Text(
                      tx.description,
                      style: textTheme.titleMedium?.copyWith(
                        color: palette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    Wrap(
                      spacing: AppSpacing.s8,
                      runSpacing: AppSpacing.s8,
                      children: [
                        if (tx.categoryName != null &&
                            tx.categoryName!.isNotEmpty)
                          _DetailChip(
                            icon: iconInfo.icon,
                            label: tx.categoryName!,
                            color: iconInfo.color,
                          ),
                        if (accountChipText != null &&
                            accountChipText.isNotEmpty)
                          _DetailChip(
                            icon: Icons.account_balance_wallet_outlined,
                            label: accountChipText,
                            color: palette.textSecondary,
                          ),
                        _DetailChip(
                          icon: syncIcon,
                          label: syncLabel,
                          color: syncColor,
                        ),
                        if (tx.reconciled)
                          _DetailChip(
                            icon: Icons.verified_outlined,
                            label: 'transactions.reconciled_badge'.tr(),
                            color: palette.incomeText,
                          ),
                        for (final tag in tx.tags)
                          _DetailChip(
                            icon: Icons.label_outline_rounded,
                            label: tag,
                            color: palette.textSecondary,
                          ),
                      ],
                    ),
                    if (tx.notes != null && tx.notes!.trim().isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.s12),
                        decoration: ShapeDecoration(
                          color: palette.raisedSurface.withValues(alpha: 0.65),
                          shape: RoundedSuperellipseBorder(
                            borderRadius: AppRadius.br12,
                            side: BorderSide(
                              color: palette.border.withValues(alpha: 0.45),
                              width: AppSpacing.hairlineBorder,
                            ),
                          ),
                        ),
                        child: Text(
                          tx.notes!.trim(),
                          style: textTheme.bodyMedium?.copyWith(
                            color: palette.textPrimary,
                          ),
                        ),
                      ),
                    ],
                    if (isFailed &&
                        tx.lastError != null &&
                        tx.lastError!.trim().isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.s12),
                        decoration: ShapeDecoration(
                          color: palette.expenseBg,
                          shape: RoundedSuperellipseBorder(
                            borderRadius: AppRadius.br12,
                            side: BorderSide(
                              color: palette.expenseText.withValues(alpha: 0.4),
                              width: AppSpacing.hairlineBorder,
                            ),
                          ),
                        ),
                        child: Text(
                          tx.lastError!.trim(),
                          style: textTheme.bodySmall?.copyWith(
                            color: palette.expenseText,
                          ),
                        ),
                      ),
                    ],
                    if (tx.splitCount > 1 &&
                        (tx.type != TransactionTypes.withdrawal ||
                            (tx.remoteId?.isEmpty ?? true))) ...[
                      const SizedBox(height: AppSpacing.s12),
                      Text(
                        'transactions.multi_split_readonly'.tr(),
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.pendingText,
                        ),
                      ),
                    ],
                    if (tx.transactionJournalId != null &&
                        tx.transactionJournalId!.trim().isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s12),
                      _RecordExtrasHost(
                        journalId: tx.transactionJournalId!.trim(),
                      ),
                    ],
                    if (tx.type == TransactionTypes.withdrawal &&
                        tx.syncState != SyncStates.synced &&
                        (tx.budgetId == null || tx.budgetId!.isEmpty)) ...[
                      const SizedBox(height: AppSpacing.s8),
                      Text(
                        'transactions.rule_budget_hint'.tr(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.textTertiary,
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.s20),
                    Divider(
                      color: palette.border.withValues(alpha: 0.45),
                      height: AppSpacing.hairlineBorder,
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ActionButton(
                          icon: Icons.delete_outline_rounded,
                          label: 'transactions.detail_delete'.tr(),
                          color: palette.expenseText,
                          onTap: () => Navigator.of(context)
                              .pop(RecordDetailAction.delete),
                        ),
                        _ActionButton(
                          icon: Icons.copy_rounded,
                          label: 'transactions.detail_duplicate'.tr(),
                          color: palette.transferText,
                          onTap: () => Navigator.of(context)
                              .pop(RecordDetailAction.duplicate),
                        ),
                        _ActionButton(
                          icon: Icons.edit_outlined,
                          label: 'transactions.detail_edit'.tr(),
                          color: palette.accentText,
                          onTap: () => Navigator.of(context)
                              .pop(RecordDetailAction.edit),
                        ),
                      ],
                    ),
                  ],
                  ),
                ),
              ),
            ],
          ),
    );
  }
}

class _RecordExtrasHost extends StatelessWidget {
  const _RecordExtrasHost({required this.journalId});

  final String journalId;

  Future<void> _pickAndAttach(BuildContext context) async {
    final bloc = context.read<RecordDetailBloc>();
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const <String>['pdf', 'jpg', 'jpeg', 'png', 'webp'],
    );
    if (files.isEmpty || !context.mounted) return;
    final file = files.first;
    final path = file.path;
    if (path == null || path.isEmpty) return;
    bloc.add(
      RecordDetailAttachmentAdded(
        journalId: journalId,
        sourceFilePath: path,
        filename: file.name,
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AttachmentItem item,
  ) async {
    final bloc = context.read<RecordDetailBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('transactions.attachment_delete_title'.tr()),
        content: Text('transactions.attachment_delete_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('common.cancel'.tr()),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text('transactions.detail_delete'.tr()),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    bloc.add(
      RecordDetailAttachmentDeleted(
        journalId: journalId,
        localId: item.localId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecordDetailBloc, RecordDetailState>(
      listenWhen: (prev, curr) => curr.effect != null && prev.effect != curr.effect,
      listener: (context, state) async {
        final effect = state.effect;
        if (effect == null) return;
        context.read<RecordDetailBloc>().add(const RecordDetailEffectCleared());
        switch (effect) {
          case RecordDetailOpenFileReady(:final path, :final filename):
            await SharePlus.instance.share(
              ShareParams(
                files: <XFile>[XFile(path)],
                text: filename,
              ),
            );
          case RecordDetailMessage(:final message, :final isKey):
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                behavior: SnackBarBehavior.floating,
                margin: dockClearedSnackBarMargin(context),
                content: Text(isKey ? message.tr() : message),
              ),
            );
        }
      },
      builder: (context, state) {
        final bloc = context.read<RecordDetailBloc>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (state.links.isNotEmpty) ...[
              _LinksSection(links: state.links),
              const SizedBox(height: AppSpacing.s12),
            ],
            _AttachmentsSection(
              attachments: state.attachments,
              isBusy: state.isBusy,
              onAttach: () => _pickAndAttach(context),
              onOpen: (item) =>
                  bloc.add(RecordDetailAttachmentOpenRequested(item)),
              onDelete: (item) => _confirmDelete(context, item),
            ),
          ],
        );
      },
    );
  }
}

class _LinksSection extends StatelessWidget {
  const _LinksSection({required this.links});

  final List<JournalLinkDisplay> links;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'transactions.links_title'.tr(),
          style: textTheme.labelSmall?.copyWith(color: palette.textSecondary),
        ),
        const SizedBox(height: AppSpacing.s6),
        for (final link in links)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s6),
            child: Row(
              children: [
                Icon(
                  Icons.link_rounded,
                  size: AppSpacing.iconXs,
                  color: palette.transferText,
                ),
                const SizedBox(width: AppSpacing.s6),
                Expanded(
                  child: Text(
                    '${link.directionLabel} · ${link.displayTarget}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _AttachmentsSection extends StatelessWidget {
  const _AttachmentsSection({
    required this.attachments,
    required this.isBusy,
    required this.onAttach,
    required this.onOpen,
    required this.onDelete,
  });

  final List<AttachmentItem> attachments;
  final bool isBusy;
  final VoidCallback onAttach;
  final ValueChanged<AttachmentItem> onOpen;
  final ValueChanged<AttachmentItem> onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'transactions.attachments_title'.tr(),
              style:
                  textTheme.labelSmall?.copyWith(color: palette.textSecondary),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: isBusy ? null : onAttach,
              icon: const Icon(Icons.attach_file_rounded, size: AppSpacing.iconXs),
              label: Text('transactions.attach_action'.tr()),
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
              ),
            ),
          ],
        ),
        for (final item in attachments)
          InkWell(
            onTap: isBusy ? null : () => onOpen(item),
            customBorder: const RoundedSuperellipseBorder(
              borderRadius: AppRadius.br12,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
              child: Row(
                children: [
                  Icon(
                    item.isFailed
                        ? Icons.error_outline_rounded
                        : (item.isPending
                            ? Icons.cloud_upload_outlined
                            : (item.hasLocalFile
                                ? Icons.description_outlined
                                : Icons.cloud_download_outlined)),
                    size: AppSpacing.iconSm,
                    color: item.isFailed
                        ? palette.expenseText
                        : (item.isPending
                            ? palette.pendingText
                            : palette.accentText),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: Text(
                      item.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: palette.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: isBusy ? null : () => onDelete(item),
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: AppSpacing.iconXs,
                      color: palette.textTertiary,
                    ),
                    visualDensity: VisualDensity.compact,
                    tooltip: 'transactions.detail_delete'.tr(),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s6,
      ),
      decoration: ShapeDecoration(
        color: color.withValues(alpha: 0.12),
        shape: StadiumBorder(
          side: BorderSide(
            color: color.withValues(alpha: 0.25),
            width: AppSpacing.hairlineBorder,
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppSpacing.iconXs, color: color),
          const SizedBox(width: AppSpacing.s6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelSmall?.copyWith(
                color: palette.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        customBorder: const RoundedSuperellipseBorder(
          borderRadius: AppRadius.br12,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.s64 + AppSpacing.s8,
            minHeight: AppSpacing.minTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: AppSpacing.iconMd, color: color),
                const SizedBox(height: AppSpacing.s4),
                Text(
                  label,
                  style: textTheme.labelSmall?.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
