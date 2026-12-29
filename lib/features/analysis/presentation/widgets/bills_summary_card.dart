import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Read-only observational card for active Firefly III Bills (no Recurrences).
class BillsSummaryCard extends StatelessWidget {
  const BillsSummaryCard({
    super.key,
    required this.bills,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
  });

  final List<BillStatusItem> bills;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;

  @override
  Widget build(BuildContext context) {
    if (bills.isEmpty) return const SizedBox.shrink();

    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final totalMinor = bills.fold<int>(0, (sum, b) => sum + b.expectedAvgMinor);
    final paidCount = bills.where((b) => b.status == BillPeriodStatus.paid).length;
    final formattedTotal = obscured
        ? '••••'
        : MoneyUtils.format(
            totalMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          );

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br16,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: AppSpacing.iconSm,
                color: palette.accentText,
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: Text(
                  'analysis.bills_title'.tr(),
                  style: textTheme.titleSmall?.copyWith(color: palette.textPrimary),
                ),
              ),
              Text(
                'analysis.bills_summary'.tr(
                  namedArgs: {
                    'paid': '$paidCount',
                    'total': '${bills.length}',
                    'amount': formattedTotal,
                  },
                ),
                style: AppTextTheme.tabular(
                  (textTheme.labelSmall ?? const TextStyle()).copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s12),
          for (var i = 0; i < bills.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.s8),
            _BillRow(
              bill: bills[i],
              currencyCode: currencyCode,
              currencySymbol: currencySymbol,
              decimalPlaces: decimalPlaces,
              obscured: obscured,
              palette: palette,
              textTheme: textTheme,
            ),
          ],
        ],
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  const _BillRow({
    required this.bill,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.obscured,
    required this.palette,
    required this.textTheme,
  });

  final BillStatusItem bill;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool obscured;
  final AmberflyThemeExtension palette;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final (label, color, icon) = switch (bill.status) {
      BillPeriodStatus.paid => (
          'analysis.bill_paid'.tr(),
          palette.incomeText,
          Icons.check_circle_outline_rounded,
        ),
      BillPeriodStatus.missed => (
          'analysis.bill_missed'.tr(),
          palette.expenseText,
          Icons.error_outline_rounded,
        ),
      BillPeriodStatus.upcoming => (
          'analysis.bill_upcoming'.tr(),
          palette.pendingText,
          Icons.schedule_rounded,
        ),
    };
    final dateFmt = DateFormat.MMMd();
    final dateNote = bill.status == BillPeriodStatus.paid && bill.paidDate != null
        ? dateFmt.format(bill.paidDate!.toLocal())
        : (bill.nextExpectedMatch != null
            ? dateFmt.format(bill.nextExpectedMatch!.toLocal())
            : null);
    final amount = obscured
        ? '••••'
        : MoneyUtils.format(
            bill.expectedAvgMinor,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            decimalPlaces: decimalPlaces,
          );

    return Row(
      children: [
        Icon(icon, size: AppSpacing.iconSm, color: color),
        const SizedBox(width: AppSpacing.s8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bill.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(color: palette.textPrimary),
              ),
              Text(
                dateNote != null ? '$label · $dateNote' : label,
                style: textTheme.labelSmall?.copyWith(color: color),
              ),
            ],
          ),
        ),
        Text(
          amount,
          style: AppTextTheme.tabular(
            (textTheme.bodyMedium ?? const TextStyle()).copyWith(
              color: palette.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
