import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/features/analysis/domain/entities/analysis_entity.dart';
import 'package:amberfly/features/analysis/presentation/widgets/account_analysis_list.dart';
import 'package:amberfly/features/analysis/presentation/widgets/bills_summary_card.dart';
import 'package:amberfly/features/analysis/presentation/widgets/budget_progress_list.dart';
import 'package:amberfly/features/analysis/presentation/widgets/category_breakdown_list.dart';
import 'package:amberfly/features/analysis/presentation/widgets/category_donut_chart.dart';
import 'package:amberfly/features/analysis/presentation/widgets/flow_bar_chart.dart';
import 'package:amberfly/features/analysis/presentation/widgets/tag_breakdown_list.dart';
import 'package:material_ui/material_ui.dart';

class AnalysisSectionContent extends StatelessWidget {
  const AnalysisSectionContent({
    super.key,
    required this.mode,
    required this.snapshot,
    required this.obscured,
    required this.onSelectPeriod,
    required this.onCategoryTap,
    required this.onBudgetTap,
    required this.onUnbudgetedTap,
    this.onTagTap,
  });

  final AnalysisViewMode mode;
  final AnalysisSnapshot snapshot;
  final bool obscured;
  final ValueChanged<DateTime> onSelectPeriod;
  final ValueChanged<CategoryBreakdownItem> onCategoryTap;
  final ValueChanged<String> onBudgetTap;
  final VoidCallback onUnbudgetedTap;
  final ValueChanged<String>? onTagTap;

  @override
  Widget build(BuildContext context) {
    return switch (mode) {
      AnalysisViewMode.budgetOverview => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BudgetProgressList(
              items: snapshot.budgetProgress,
              unbudgetedExpenseMinor: snapshot.unbudgetedExpenseMinor,
              unbudgetedExpenseCount: snapshot.unbudgetedExpenseCount,
              currencyCode: snapshot.currencyCode,
              currencySymbol: snapshot.currencySymbol,
              decimalPlaces: snapshot.decimalPlaces,
              obscured: obscured,
              onBudgetTap: onBudgetTap,
              onUnbudgetedTap: onUnbudgetedTap,
            ),
            if (snapshot.bills.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.s12),
              BillsSummaryCard(
                bills: snapshot.bills,
                currencyCode: snapshot.currencyCode,
                currencySymbol: snapshot.currencySymbol,
                decimalPlaces: snapshot.decimalPlaces,
                obscured: obscured,
              ),
            ],
          ],
        ),
      AnalysisViewMode.tagOverview => TagBreakdownList(
          items: snapshot.tagBreakdown,
          currencyCode: snapshot.currencyCode,
          currencySymbol: snapshot.currencySymbol,
          decimalPlaces: snapshot.decimalPlaces,
          obscured: obscured,
          onTagTap: onTagTap ?? (_) {},
        ),
      AnalysisViewMode.expenseOverview => _BreakdownSection(
          items: snapshot.expenseCategories,
          currencyCode: snapshot.currencyCode,
          currencySymbol: snapshot.currencySymbol,
          decimalPlaces: snapshot.decimalPlaces,
          isExpense: true,
          obscured: obscured,
          onCategoryTap: onCategoryTap,
        ),
      AnalysisViewMode.incomeOverview => _BreakdownSection(
          items: snapshot.incomeCategories,
          currencyCode: snapshot.currencyCode,
          currencySymbol: snapshot.currencySymbol,
          decimalPlaces: snapshot.decimalPlaces,
          isExpense: false,
          obscured: obscured,
          onCategoryTap: onCategoryTap,
        ),
      AnalysisViewMode.expenseFlow || AnalysisViewMode.incomeFlow => RepaintBoundary(
          child: FlowBarChart(
            bars: snapshot.expenseFlow,
            incomeBars: snapshot.incomeFlow,
            currencyCode: snapshot.currencyCode,
            currencySymbol: snapshot.currencySymbol,
            decimalPlaces: snapshot.decimalPlaces,
            isExpense: true,
            obscured: obscured,
            onBarTap: (bar) => onSelectPeriod(bar.start),
          ),
        ),
      AnalysisViewMode.accountAnalysis => AccountAnalysisList(
          items: snapshot.accountFlows,
          currencyCode: snapshot.currencyCode,
          currencySymbol: snapshot.currencySymbol,
          decimalPlaces: snapshot.decimalPlaces,
          obscured: obscured,
        ),
    };
  }
}

class _BreakdownSection extends StatelessWidget {
  const _BreakdownSection({
    required this.items,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    required this.isExpense,
    required this.obscured,
    required this.onCategoryTap,
  });

  final List<CategoryBreakdownItem> items;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final bool isExpense;
  final bool obscured;
  final ValueChanged<CategoryBreakdownItem> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final list = CategoryBreakdownList(
      items: items,
      currencyCode: currencyCode,
      currencySymbol: currencySymbol,
      decimalPlaces: decimalPlaces,
      isExpense: isExpense,
      obscured: obscured,
      onCategoryTap: onCategoryTap,
    );
    if (items.isEmpty) return list;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CategoryDonutChart(
          items: items,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          decimalPlaces: decimalPlaces,
          isExpense: isExpense,
          obscured: obscured,
        ),
        const SizedBox(height: AppSpacing.s12),
        list,
      ],
    );
  }
}
