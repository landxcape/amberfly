import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/features/accounts/domain/entities/account_transaction_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:amberfly/shared/widgets/states/state_views.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

class AccountHeaderCard extends StatelessWidget {
  const AccountHeaderCard({
    super.key,
    required this.account,
    required this.obscured,
  });

  final AccountEntity account;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconData = CategoryIconMap.accountIcon(account.type);

    return GrainSurface(
      padding: const EdgeInsets.all(AppSpacing.s20),
      color: Color.lerp(
        palette.surface,
        palette.accentContainer,
        isDark ? 0.55 : 0.72,
      )!,
      borderRadius: AppRadius.br24,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.s48,
            height: AppSpacing.s48,
            decoration: ShapeDecoration(
              color: palette.accentContainer,
              shape: const RoundedSuperellipseBorder(
                borderRadius: AppRadius.br16,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              iconData,
              size: AppSpacing.iconLg,
              color: palette.accentText,
            ),
          ),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.name,
                  style: textTheme.titleLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.s4),
                Text(
                  'account_detail.all_time_subtitle'.tr(),
                  style: textTheme.labelSmall?.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          AmountText(
            amountMinor: account.liveBalanceMinor,
            currencyCode: account.currencyCode,
            currencySymbol: account.currencySymbol,
            decimalPlaces: account.currencyDecimalPlaces,
            obscured: obscured,
            useSemanticColor: account.liveBalanceMinor < 0,
            style: textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class AccountControlsBar extends StatelessWidget {
  const AccountControlsBar({
    super.key,
    required this.totalCount,
    required this.sortAscending,
    required this.onToggleSort,
    this.onAdjustBalance,
  });

  final int totalCount;
  final bool sortAscending;
  final VoidCallback onToggleSort;
  final VoidCallback? onAdjustBalance;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final sortLabel = sortAscending
        ? 'account_detail.sort_old_to_new'.tr()
        : 'account_detail.sort_new_to_old'.tr();

    return Row(
      children: [
        Expanded(
          child: Text(
            'account_detail.total_records'.tr(
              namedArgs: {'count': '$totalCount'},
            ),
            style: textTheme.labelMedium?.copyWith(
              color: palette.textSecondary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (onAdjustBalance != null) ...[
          const SizedBox(width: AppSpacing.s8),
          TextButton.icon(
            onPressed: onAdjustBalance,
            style: TextButton.styleFrom(
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
              shape: const StadiumBorder(),
              foregroundColor: palette.accentText,
              backgroundColor: palette.accentContainer,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
            ),
            icon: const Icon(
              Icons.tune_rounded,
              size: AppSpacing.iconSm,
            ),
            label: Text(
              'account_detail.adjust_action'.tr(),
              style: textTheme.labelSmall?.copyWith(color: palette.accentText),
            ),
          ),
        ],
        const SizedBox(width: AppSpacing.s8),
        Semantics(
          button: true,
          label: sortLabel,
          child: TextButton.icon(
            onPressed: onToggleSort,
            style: TextButton.styleFrom(
              minimumSize: const Size(
                AppSpacing.minTouchTarget,
                AppSpacing.minTouchTarget,
              ),
              shape: const StadiumBorder(),
              foregroundColor: palette.accentText,
              backgroundColor: palette.accentContainer,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
            ),
            icon: Icon(
              sortAscending
                  ? Icons.arrow_upward_rounded
                  : Icons.arrow_downward_rounded,
              size: AppSpacing.iconSm,
            ),
            label: Text(
              sortLabel,
              style: textTheme.labelSmall?.copyWith(color: palette.accentText),
            ),
          ),
        ),
      ],
    );
  }
}

class AccountMonthHeaderDelegate extends SliverPersistentHeaderDelegate {
  const AccountMonthHeaderDelegate({
    required this.monthLabel,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.textStyle,
  });

  final String monthLabel;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final TextStyle? textStyle;

  static const double _height = AppSpacing.s40;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      height: _height,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
      ),
      alignment: Alignment.centerLeft,
      decoration: ShapeDecoration(
        color: backgroundColor,
        shape: Border(
          bottom: BorderSide(
            color: borderColor.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
        ),
      ),
      child: Semantics(
        header: true,
        child: Text(
          monthLabel,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textStyle?.copyWith(color: textColor),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant AccountMonthHeaderDelegate oldDelegate) {
    return monthLabel != oldDelegate.monthLabel ||
        backgroundColor != oldDelegate.backgroundColor ||
        borderColor != oldDelegate.borderColor ||
        textColor != oldDelegate.textColor ||
        textStyle != oldDelegate.textStyle;
  }
}

class AccountTransactionRow extends StatelessWidget {
  const AccountTransactionRow({
    super.key,
    required this.accountId,
    required this.record,
    required this.obscured,
    required this.onTap,
  });

  final String accountId;
  final AccountTransactionRecord record;
  final bool obscured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final dayLabel = DateFormat('dd').format(record.date.toLocal());
    final isTransfer = record.type == TransactionTypes.transfer;
    final isIncomingTransfer = isTransfer && record.destinationId == accountId;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolved = isTransfer
        ? (icon: Icons.swap_horiz_rounded, color: palette.transferText)
        : CategoryIconMap.resolve(record.categoryName, palette);
    final badgeBg = isTransfer
        ? palette.transferBg
        : resolved.color.withValues(alpha: isDark ? 0.16 : 0.14);
    final badgeFg = isTransfer
        ? palette.transferText
        : AppColors.ensureContrast(
            resolved.color,
            Color.alphaBlend(badgeBg, palette.bg),
            lighten: isDark,
          );

    final title = isTransfer
        ? '[${record.sourceName ?? '—'} > ${record.destinationName ?? '—'}]'
        : (record.categoryName?.isNotEmpty == true
            ? record.categoryName!
            : record.description);

    final subtitle = _buildSubtitle(record, title);

    final signedAmount = switch (record.type) {
      TransactionTypes.withdrawal => -record.amountMinor.abs(),
      TransactionTypes.deposit => record.amountMinor.abs(),
      TransactionTypes.transfer => isIncomingTransfer
          ? record.amountMinor.abs()
          : -record.amountMinor.abs(),
      _ => record.amountMinor,
    };

    final amountColor = switch (record.type) {
      TransactionTypes.withdrawal => palette.expenseText,
      TransactionTypes.deposit => palette.incomeText,
      TransactionTypes.transfer => palette.transferText,
      _ => palette.textPrimary,
    };

    return Semantics(
      button: true,
      label: title,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSpacing.minTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s16,
              vertical: AppSpacing.s12,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: AppSpacing.s24,
                  child: Text(
                    dayLabel,
                    style: AppTextTheme.tabular(
                      textTheme.titleMedium?.copyWith(
                            color: palette.textSecondary,
                          ) ??
                          const TextStyle(),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
                Container(
                  width: AppSpacing.s40,
                  height: AppSpacing.s40,
                  decoration: ShapeDecoration(
                    color: badgeBg,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    resolved.icon,
                    size: AppSpacing.iconMd,
                    color: badgeFg,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: textTheme.bodyMedium?.copyWith(
                          color: palette.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null ||
                          record.syncState != SyncStates.synced) ...[
                        const SizedBox(height: AppSpacing.s2),
                        Row(
                          children: [
                            if (record.syncState != SyncStates.synced) ...[
                              _SyncDot(syncState: record.syncState),
                              const SizedBox(width: AppSpacing.s4),
                            ],
                            if (subtitle != null)
                              Expanded(
                                child: Text(
                                  subtitle,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: palette.textSecondary,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                AmountText(
                  amountMinor: signedAmount,
                  currencyCode: record.currencyCode,
                  currencySymbol: record.currencySymbol,
                  decimalPlaces: record.currencyDecimalPlaces,
                  showSign: true,
                  obscured: obscured,
                  style: textTheme.titleMedium?.copyWith(color: amountColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String? _buildSubtitle(AccountTransactionRecord record, String title) {
    final note = record.notes?.trim();
    if (note != null && note.isNotEmpty) return note;
    final desc = record.description.trim();
    if (desc.isNotEmpty && desc != title) return desc;
    return null;
  }
}

class _SyncDot extends StatelessWidget {
  const _SyncDot({required this.syncState});

  final String syncState;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final isFailed = syncState == SyncStates.failed;
    return Semantics(
      label: isFailed
          ? 'transactions.failed_badge'.tr()
          : 'transactions.pending_badge'.tr(),
      child: Icon(
        isFailed ? Icons.error_outline_rounded : Icons.schedule_rounded,
        size: AppSpacing.iconXs,
        color: isFailed ? palette.expenseText : palette.pendingText,
      ),
    );
  }
}
