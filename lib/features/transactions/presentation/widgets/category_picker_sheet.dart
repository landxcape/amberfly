import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/utils/category_icon_map.dart';
import 'package:amberfly/features/transactions/domain/entities/transaction_entity.dart';
import 'package:amberfly/shared/widgets/floating_grain_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

/// Sentinel wrapper so popping `null` (dismiss) is distinguishable from
/// explicitly choosing "No category".
class CategoryPickerResult {
  const CategoryPickerResult(this.categoryId);
  final String? categoryId;
}

/// Tall frosted bottom sheet with a 3-column icon grid, pinning up to 6 MRU
/// categories first followed by all remaining categories and "No category".
class CategoryPickerSheet extends StatelessWidget {
  const CategoryPickerSheet({
    super.key,
    required this.categories,
    required this.mruCategories,
    required this.selectedCategoryId,
    this.transactionType,
  });

  final List<EditorCategoryOption> categories;
  final List<EditorCategoryOption> mruCategories;
  final String? selectedCategoryId;
  final String? transactionType;

  static Future<CategoryPickerResult?> show({
    required BuildContext context,
    required List<EditorCategoryOption> categories,
    required List<EditorCategoryOption> mruCategories,
    required String? selectedCategoryId,
    String? transactionType,
  }) {
    return showModalBottomSheet<CategoryPickerResult>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => CategoryPickerSheet(
        categories: categories,
        mruCategories: mruCategories,
        selectedCategoryId: selectedCategoryId,
        transactionType: transactionType,
      ),
    );
  }

  bool _matchesType(EditorCategoryOption c) => switch (transactionType) {
        'withdrawal' => c.usedForExpense,
        'deposit' => c.usedForIncome,
        'transfer' => c.usedForTransfer,
        _ => true,
      };

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;
    final activeCategories = categories.toList();
    final activeMru = mruCategories.toList();
    final hasTypeHints = transactionType != null && activeCategories.any(_matchesType);
    final typeMatchedMru = hasTypeHints
        ? activeMru.where(_matchesType).take(6).toList()
        : activeMru.take(6).toList();
    final pinnedMru = typeMatchedMru.isNotEmpty ? typeMatchedMru : activeMru.take(6).toList();
    final pinnedIds = pinnedMru.map((c) => c.id).toSet();
    final matching = hasTypeHints
        ? activeCategories.where((c) => _matchesType(c) && !pinnedIds.contains(c.id)).toList()
        : activeCategories.where((c) => !pinnedIds.contains(c.id)).toList();
    final other = hasTypeHints
        ? activeCategories.where((c) => !_matchesType(c) && !pinnedIds.contains(c.id)).toList()
        : const <EditorCategoryOption>[];
    final matchingHeader = switch (transactionType) {
      'withdrawal' => 'categories.filter_expense'.tr(),
      'deposit' => 'categories.filter_income'.tr(),
      _ => 'transactions.category_label'.tr(),
    };
    return FloatingGrainSheet(
      maxHeightFactor: 0.78,
      child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenHorizontal,
                  AppSpacing.s16,
                  AppSpacing.screenHorizontal,
                  AppSpacing.s12,
                ),
                child: Text(
                  'transactions.select_category'.tr(),
                  style: textTheme.titleLarge?.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
              ),
              Divider(
                height: AppSpacing.hairlineBorder,
                thickness: AppSpacing.hairlineBorder,
                color: palette.border.withValues(alpha: 0.45),
              ),
              Flexible(
                child: CustomScrollView(
                  shrinkWrap: true,
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenHorizontal,
                        AppSpacing.s12,
                        AppSpacing.screenHorizontal,
                        AppSpacing.s8,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _NoCategoryTile(
                          isSelected: selectedCategoryId == null,
                          onTap: () => Navigator.of(context)
                              .pop(const CategoryPickerResult(null)),
                        ),
                      ),
                    ),
                    if (pinnedMru.isNotEmpty) ...[
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontal,
                          AppSpacing.s8,
                          AppSpacing.screenHorizontal,
                          AppSpacing.s8,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            'transactions.mru_categories_label'.tr(),
                            style: textTheme.labelMedium?.copyWith(
                              color: palette.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      _buildGrid(context, pinnedMru),
                    ],
                    if (matching.isNotEmpty) ...[
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontal,
                          AppSpacing.s16,
                          AppSpacing.screenHorizontal,
                          AppSpacing.s8,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            matchingHeader,
                            style: textTheme.labelMedium?.copyWith(
                              color: palette.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      _buildGrid(context, matching),
                    ],
                    if (other.isNotEmpty) ...[
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenHorizontal,
                          AppSpacing.s16,
                          AppSpacing.screenHorizontal,
                          AppSpacing.s8,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            'categories.other_categories_label'.tr(),
                            style: textTheme.labelMedium?.copyWith(
                              color: palette.textTertiary,
                            ),
                          ),
                        ),
                      ),
                      _buildGrid(context, other),
                    ],
                    const SliverPadding(
                      padding: EdgeInsets.only(bottom: AppSpacing.s24),
                    ),
                  ],
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildGrid(BuildContext context, List<EditorCategoryOption> items) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
      ),
      sliver: SliverGrid.builder(
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: AppSpacing.s8,
          mainAxisSpacing: AppSpacing.s8,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (ctx, index) {
          final cat = items[index];
          return _CategoryGridTile(
            category: cat,
            isSelected: cat.id == selectedCategoryId,
            onTap: () => Navigator.of(ctx).pop(CategoryPickerResult(cat.id)),
          );
        },
      ),
    );
  }
}

class _NoCategoryTile extends StatelessWidget {
  const _NoCategoryTile({
    required this.isSelected,
    required this.onTap,
  });

  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final label = 'transactions.no_category_option'.tr();

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: Material(
        color: isSelected ? palette.accentContainer : AppColors.transparent,
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br12),
        child: InkWell(
          onTap: onTap,
          customBorder: const RoundedSuperellipseBorder(
            borderRadius: AppRadius.br12,
          ),
          child: Container(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTouchTarget,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.s12,
              vertical: AppSpacing.s8,
            ),
            decoration: isSelected
                ? null
                : ShapeDecoration(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                      side: BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                    ),
                  ),
            child: Row(
              children: [
                Icon(
                  Icons.block_rounded,
                  size: AppSpacing.iconSm,
                  color:
                      isSelected ? palette.accentText : palette.textSecondary,
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: isSelected
                              ? palette.accentText
                              : palette.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_rounded,
                    size: AppSpacing.iconSm,
                    color: palette.accentText,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryGridTile extends StatelessWidget {
  const _CategoryGridTile({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final EditorCategoryOption category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final iconInfo = CategoryIconMap.resolve(
      category.name,
      palette,
      iconKey: category.iconKey,
    );

    return Semantics(
      button: true,
      selected: isSelected,
      label: category.name,
      child: Material(
        color: isSelected ? palette.accentContainer : palette.surface,
        shape: const RoundedSuperellipseBorder(borderRadius: AppRadius.br16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const RoundedSuperellipseBorder(
            borderRadius: AppRadius.br16,
          ),
          child: Container(
            constraints: const BoxConstraints(
              minHeight: AppSpacing.minTouchTarget,
            ),
            padding: const EdgeInsets.all(AppSpacing.s8),
            decoration: isSelected
                ? null
                : ShapeDecoration(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br16,
                      side: BorderSide(
                        color: palette.border.withValues(alpha: 0.45),
                        width: AppSpacing.hairlineBorder,
                      ),
                    ),
                  ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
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
                const SizedBox(height: AppSpacing.s6),
                Text(
                  category.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: isSelected
                            ? palette.accentText
                            : palette.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
