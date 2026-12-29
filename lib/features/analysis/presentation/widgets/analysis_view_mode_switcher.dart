import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

enum _AnalysisTab { breakdown, trend, accounts }

class AnalysisViewModeSwitcher extends StatelessWidget {
  const AnalysisViewModeSwitcher({
    super.key,
    required this.value,
    required this.hasAnyBudgets,
    required this.onChanged,
  });

  final AnalysisViewMode value;
  final bool hasAnyBudgets;
  final ValueChanged<AnalysisViewMode> onChanged;

  _AnalysisTab get _activeTab => switch (value) {
        AnalysisViewMode.expenseOverview ||
        AnalysisViewMode.incomeOverview ||
        AnalysisViewMode.budgetOverview ||
        AnalysisViewMode.tagOverview =>
          _AnalysisTab.breakdown,
        AnalysisViewMode.expenseFlow || AnalysisViewMode.incomeFlow => _AnalysisTab.trend,
        AnalysisViewMode.accountAnalysis => _AnalysisTab.accounts,
      };

  bool get _isExpense => switch (value) {
        AnalysisViewMode.incomeOverview || AnalysisViewMode.incomeFlow => false,
        _ => true,
      };

  bool get _isBudget => value == AnalysisViewMode.budgetOverview;
  bool get _isTags => value == AnalysisViewMode.tagOverview;

  void _selectTab(_AnalysisTab tab) {
    final next = switch (tab) {
      _AnalysisTab.breakdown =>
        _isExpense ? AnalysisViewMode.expenseOverview : AnalysisViewMode.incomeOverview,
      _AnalysisTab.trend =>
        _isExpense ? AnalysisViewMode.expenseFlow : AnalysisViewMode.incomeFlow,
      _AnalysisTab.accounts => AnalysisViewMode.accountAnalysis,
    };
    onChanged(next);
  }

  void _selectExpense(bool expense) {
    final next = switch (_activeTab) {
      _AnalysisTab.breakdown =>
        expense ? AnalysisViewMode.expenseOverview : AnalysisViewMode.incomeOverview,
      _AnalysisTab.trend =>
        expense ? AnalysisViewMode.expenseFlow : AnalysisViewMode.incomeFlow,
      _AnalysisTab.accounts => AnalysisViewMode.accountAnalysis,
    };
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final activeTab = _activeTab;
    final showDimensionToggle = activeTab == _AnalysisTab.breakdown;
    final showPolarityToggle = activeTab == _AnalysisTab.breakdown && !_isBudget && !_isTags;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GrainSurface(
          color: palette.surface,
          borderRadius: AppRadius.br16,
          borderSide: BorderSide(
            color: palette.border.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          ),
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Row(
            children: [
              Expanded(
                child: _SegmentButton(
                  label: 'analysis.tab_breakdown'.tr(),
                  selected: activeTab == _AnalysisTab.breakdown,
                  onTap: () => _selectTab(_AnalysisTab.breakdown),
                ),
              ),
              Expanded(
                child: _SegmentButton(
                  label: 'analysis.tab_trend'.tr(),
                  selected: activeTab == _AnalysisTab.trend,
                  onTap: () => _selectTab(_AnalysisTab.trend),
                ),
              ),
              Expanded(
                child: _SegmentButton(
                  label: 'analysis.tab_accounts'.tr(),
                  selected: activeTab == _AnalysisTab.accounts,
                  onTap: () => _selectTab(_AnalysisTab.accounts),
                ),
              ),
            ],
          ),
        ),
        if (showDimensionToggle) ...[
          const SizedBox(height: AppSpacing.s8),
          Row(
            children: [
              if (hasAnyBudgets) ...[
                Expanded(
                  child: _PolarityToggle(
                    label: 'analysis.dimension_budget'.tr(),
                    selected: _isBudget,
                    activeColor: palette.accentText,
                    activeBg: palette.accentContainer,
                    onTap: () => onChanged(AnalysisViewMode.budgetOverview),
                  ),
                ),
                const SizedBox(width: AppSpacing.s8),
              ],
              Expanded(
                child: _PolarityToggle(
                  label: 'analysis.dimension_category'.tr(),
                  selected: !_isBudget && !_isTags,
                  activeColor: palette.accentText,
                  activeBg: palette.accentContainer,
                  onTap: () {
                    if (_isBudget || _isTags) onChanged(AnalysisViewMode.expenseOverview);
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: _PolarityToggle(
                  label: 'analysis.dimension_tags'.tr(),
                  selected: _isTags,
                  activeColor: palette.accentText,
                  activeBg: palette.accentContainer,
                  onTap: () => onChanged(AnalysisViewMode.tagOverview),
                ),
              ),
            ],
          ),
        ],
        if (showPolarityToggle) ...[
          const SizedBox(height: AppSpacing.s8),
          Row(
            children: [
              Expanded(
                child: _PolarityToggle(
                  label: 'analysis.expense_short'.tr(),
                  selected: _isExpense,
                  activeColor: palette.expenseText,
                  activeBg: palette.expenseBg,
                  onTap: () => _selectExpense(true),
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: _PolarityToggle(
                  label: 'analysis.income_short'.tr(),
                  selected: !_isExpense,
                  activeColor: palette.incomeText,
                  activeBg: palette.incomeBg,
                  onTap: () => _selectExpense(false),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected ? palette.accentContainer : AppColors.transparent,
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium?.copyWith(
                  color: selected ? palette.accentText : palette.textSecondary,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PolarityToggle extends StatelessWidget {
  const _PolarityToggle({
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.activeBg,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color activeColor;
  final Color activeBg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected ? activeBg : palette.surface,
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
          child: Container(
            constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
            alignment: Alignment.center,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: selected ? activeColor : palette.textSecondary,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
