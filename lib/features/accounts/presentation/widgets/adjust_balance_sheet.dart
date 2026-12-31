import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:amberfly/features/accounts/domain/entities/account_entity.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

typedef AdjustBalanceResult = ({int targetBalanceMinor, String? note});

Future<AdjustBalanceResult?> showAdjustBalanceSheet(
  BuildContext context, {
  required AccountEntity account,
}) {
  return showFloatingGrainSheet<AdjustBalanceResult>(
    context: context,
    builder: (_) => _AdjustBalanceSheet(account: account),
  );
}

class _AdjustBalanceSheet extends StatefulWidget {
  const _AdjustBalanceSheet({required this.account});

  final AccountEntity account;

  @override
  State<_AdjustBalanceSheet> createState() => _AdjustBalanceSheetState();
}

class _AdjustBalanceSheetState extends State<_AdjustBalanceSheet> {
  late final TextEditingController _targetController;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _targetController = TextEditingController(
      text: MoneyUtils.toApiDecimalString(
        widget.account.liveBalanceMinor,
        decimalPlaces: widget.account.currencyDecimalPlaces,
      ),
    );
  }

  @override
  void dispose() {
    _targetController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final account = widget.account;
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final currentText = MoneyUtils.format(
      account.liveBalanceMinor,
      currencyCode: account.currencyCode,
      currencySymbol: account.currencySymbol,
      decimalPlaces: account.currencyDecimalPlaces,
    );
    return FloatingGrainSheet(
      maxHeightFactor: 0.82,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s0,
        AppSpacing.screenHorizontal,
        AppSpacing.s20,
      ),
      child: SingleChildScrollView(
        child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.s16),
          Text(
            'account_detail.adjust_title'.tr(),
                style: textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.s4),
              Text(
                'account_detail.adjust_subtitle'.tr(
                  namedArgs: {'account': account.name},
                ),
                style: textTheme.bodySmall?.copyWith(color: palette.textSecondary),
              ),
              const SizedBox(height: AppSpacing.s16),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: palette.raisedSurface,
                  shape: RoundedSuperellipseBorder(
                    borderRadius: AppRadius.br12,
                    side: BorderSide(
                      color: palette.border.withValues(alpha: 0.45),
                      width: AppSpacing.hairlineBorder,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s12,
                    vertical: AppSpacing.s12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'account_detail.adjust_current'.tr(),
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                      Text(
                        currentText,
                        style: textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              TextField(
                controller: _targetController,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'account_detail.adjust_target_label'.tr(),
                  prefixText: '${account.currencySymbol} ',
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              TextField(
                controller: _noteController,
                textInputAction: TextInputAction.done,
                maxLines: 2,
                minLines: 1,
                decoration: InputDecoration(
                  labelText: 'account_detail.adjust_note_label'.tr(),
                  hintText: 'account_detail.adjust_note_hint'.tr(),
                ),
              ),
              const SizedBox(height: AppSpacing.s16),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _targetController,
                builder: (context, value, _) {
                  final parsedTarget = MoneyUtils.parseToMinor(
                    value.text.trim(),
                    decimalPlaces: account.currencyDecimalPlaces,
                  );
                  final delta = parsedTarget == null
                      ? null
                      : parsedTarget - account.liveBalanceMinor;
                  final withinLimit = delta != null &&
                      FireflyTextUtils.isAmountWithinLimit(
                        delta.abs(),
                        decimalPlaces: account.currencyDecimalPlaces,
                      );
                  final canSubmit = parsedTarget != null &&
                      delta != null &&
                      delta != 0 &&
                      withinLimit;

                  final String deltaLabel;
                  final Color deltaColor;
                  if (parsedTarget == null) {
                    deltaLabel = 'account_detail.adjust_invalid'.tr();
                    deltaColor = palette.expenseText;
                  } else if (delta == 0) {
                    deltaLabel = 'account_detail.adjust_no_change'.tr();
                    deltaColor = palette.textSecondary;
                  } else if (!withinLimit) {
                    deltaLabel = 'account_detail.adjust_too_large'.tr();
                    deltaColor = palette.expenseText;
                  } else {
                    final formattedDelta = MoneyUtils.format(
                      delta.abs(),
                      currencyCode: account.currencyCode,
                      currencySymbol: account.currencySymbol,
                      decimalPlaces: account.currencyDecimalPlaces,
                    );
                    deltaLabel = delta > 0
                        ? 'account_detail.adjust_delta_add'.tr(
                            namedArgs: {'amount': formattedDelta},
                          )
                        : 'account_detail.adjust_delta_sub'.tr(
                            namedArgs: {'amount': formattedDelta},
                          );
                    deltaColor = delta > 0 ? palette.incomeText : palette.expenseText;
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        deltaLabel,
                        style: textTheme.labelMedium?.copyWith(color: deltaColor),
                      ),
                      const SizedBox(height: AppSpacing.s16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(
                                shape: const RoundedSuperellipseBorder(
                                  borderRadius: AppRadius.br12,
                                ),
                              ),
                              child: Text('common.cancel'.tr()),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s12),
                          Expanded(
                            child: FilledButton(
                              onPressed: !canSubmit
                                  ? null
                                  : () {
                                      final trimmedNote = _noteController.text.trim();
                                      Navigator.of(context).pop((
                                        targetBalanceMinor: parsedTarget,
                                        note: trimmedNote.isEmpty ? null : trimmedNote,
                                      ));
                                    },
                              style: FilledButton.styleFrom(
                                shape: const RoundedSuperellipseBorder(
                                  borderRadius: AppRadius.br12,
                                ),
                              ),
                              child: Text('account_detail.adjust_submit'.tr()),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
      ),
    );
  }
}
