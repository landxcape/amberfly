import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Compact frosted Year/Month jump picker so users can jump straight to any
/// historical month (e.g. July 2025) without tapping `<` repeatedly.
class MonthPickerSheet extends StatefulWidget {
  const MonthPickerSheet({
    super.key,
    required this.initialDate,
    this.minYear = 2000,
    this.maxYear,
    this.yearOnly = false,
  });

  final DateTime initialDate;
  final int minYear;
  final int? maxYear;
  final bool yearOnly;

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime initialDate,
    int minYear = 2000,
    int? maxYear,
    bool yearOnly = false,
  }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      useRootNavigator: true,
      backgroundColor: AppColors.transparent,
      isScrollControlled: true,
      builder: (_) => MonthPickerSheet(
        initialDate: initialDate,
        minYear: minYear,
        maxYear: maxYear,
        yearOnly: yearOnly,
      ),
    );
  }

  @override
  State<MonthPickerSheet> createState() => _MonthPickerSheetState();
}

class _MonthPickerSheetState extends State<MonthPickerSheet> {
  late final ValueNotifier<int> _year;
  late final int _maxYear;

  @override
  void initState() {
    super.initState();
    _maxYear = widget.maxYear ?? DateTime.now().year;
    final initialYear = widget.initialDate.year;
    _year = ValueNotifier<int>(initialYear > _maxYear ? _maxYear : initialYear);
  }

  @override
  void dispose() {
    _year.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return FloatingGrainSheet(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenHorizontal,
        AppSpacing.s0,
        AppSpacing.screenHorizontal,
        AppSpacing.s24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppSpacing.s12),
          ValueListenableBuilder<int>(
              valueListenable: _year,
              builder: (context, year, _) {
                final canPrevYear = year > widget.minYear;
                final canNextYear = year < _maxYear;
                return Row(
                  children: [
                    IconButton(
                      onPressed: canPrevYear
                          ? () {
                              HapticFeedback.selectionClick();
                              _year.value--;
                            }
                          : null,
                      tooltip: 'common.previous_period'.tr(),
                      constraints: const BoxConstraints(
                        minWidth: AppSpacing.minTouchTarget,
                        minHeight: AppSpacing.minTouchTarget,
                      ),
                      icon: Icon(
                        Icons.chevron_left_rounded,
                        color: canPrevYear ? palette.textPrimary : palette.textTertiary,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          '$year',
                          style: textTheme.titleLarge?.copyWith(color: palette.textPrimary),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: canNextYear
                          ? () {
                              HapticFeedback.selectionClick();
                              _year.value++;
                            }
                          : null,
                      tooltip: 'common.next_period'.tr(),
                      constraints: const BoxConstraints(
                        minWidth: AppSpacing.minTouchTarget,
                        minHeight: AppSpacing.minTouchTarget,
                      ),
                      icon: Icon(
                        Icons.chevron_right_rounded,
                        color: canNextYear ? palette.textPrimary : palette.textTertiary,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.s12),
            if (widget.yearOnly)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 12,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: AppSpacing.s8,
                  mainAxisSpacing: AppSpacing.s8,
                  childAspectRatio: 2.1,
                ),
                itemBuilder: (context, index) {
                  final year = _maxYear - (11 - index);
                  if (year < widget.minYear) return const SizedBox.shrink();
                  final isSelected = year == widget.initialDate.year;
                  return Semantics(
                    button: true,
                    selected: isSelected,
                    label: '$year',
                    child: Material(
                      color:
                          isSelected ? palette.accentContainer : palette.surface,
                      shape: const RoundedSuperellipseBorder(
                        borderRadius: AppRadius.br12,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.of(context).pop(DateTime(year, 1, 1)),
                        customBorder: const RoundedSuperellipseBorder(
                          borderRadius: AppRadius.br12,
                        ),
                        child: DecoratedBox(
                          decoration: isSelected
                              ? const ShapeDecoration(
                                  shape: RoundedSuperellipseBorder(
                                    borderRadius: AppRadius.br12,
                                  ),
                                )
                              : ShapeDecoration(
                                  shape: RoundedSuperellipseBorder(
                                    borderRadius: AppRadius.br12,
                                    side: BorderSide(
                                      color:
                                          palette.border.withValues(alpha: 0.45),
                                      width: AppSpacing.hairlineBorder,
                                    ),
                                  ),
                                ),
                          child: Center(
                            child: Text(
                              '$year',
                              style: textTheme.labelLarge?.copyWith(
                                color: isSelected
                                    ? palette.accentText
                                    : palette.textPrimary,
                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              )
            else
              ValueListenableBuilder<int>(
                valueListenable: _year,
                builder: (context, year, _) {
                  final now = DateTime.now();
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 12,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: AppSpacing.s8,
                      mainAxisSpacing: AppSpacing.s8,
                      childAspectRatio: 2.1,
                    ),
                    itemBuilder: (context, index) {
                      final month = index + 1;
                      final isFuture = year > now.year ||
                          (year == now.year && month > now.month);
                      final isSelected =
                          year == widget.initialDate.year && month == widget.initialDate.month;
                      final label = DateFormat.MMM().format(DateTime(year, month));

                      return Semantics(
                        button: true,
                        enabled: !isFuture,
                        selected: isSelected,
                        label: DateFormat.yMMMM().format(DateTime(year, month)),
                        child: Material(
                          color: isSelected
                              ? palette.accentContainer
                              : palette.surface,
                          shape: const RoundedSuperellipseBorder(
                            borderRadius: AppRadius.br12,
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: isFuture
                                ? null
                                : () => Navigator.of(context).pop(DateTime(year, month, 1)),
                            customBorder: const RoundedSuperellipseBorder(
                              borderRadius: AppRadius.br12,
                            ),
                            child: DecoratedBox(
                              decoration: isSelected
                                  ? const ShapeDecoration(
                                      shape: RoundedSuperellipseBorder(
                                        borderRadius: AppRadius.br12,
                                      ),
                                    )
                                  : ShapeDecoration(
                                      shape: RoundedSuperellipseBorder(
                                        borderRadius: AppRadius.br12,
                                        side: BorderSide(
                                          color: palette.border
                                              .withValues(alpha: 0.45),
                                          width: AppSpacing.hairlineBorder,
                                        ),
                                      ),
                                    ),
                              child: Center(
                                child: Text(
                                  label,
                                  style: textTheme.labelLarge?.copyWith(
                                    color: isFuture
                                        ? palette.textTertiary
                                        : (isSelected
                                            ? palette.accentText
                                            : palette.textPrimary),
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            const SizedBox(height: AppSpacing.s12),
            SizedBox(
              width: double.infinity,
              height: AppSpacing.minTouchTarget,
              child: TextButton.icon(
                onPressed: () {
                  HapticFeedback.selectionClick();
                  final now = DateTime.now();
                  Navigator.of(context).pop(DateTime(now.year, now.month, 1));
                },
                icon: const Icon(Icons.today_rounded, size: AppSpacing.iconSm),
                label: Text('period.this_month'.tr()),
              ),
            ),
          ],
        ),
    );
  }
}
