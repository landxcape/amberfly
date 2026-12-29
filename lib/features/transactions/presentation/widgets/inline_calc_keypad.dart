import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Compact flat inline calculator bar (`+ − × ÷ =`) attached to the amount input.
class InlineCalcBar extends StatelessWidget {
  const InlineCalcBar({
    super.key,
    required this.onInsertOperator,
    required this.onEvaluate,
    required this.showEvaluate,
  });

  final ValueChanged<String> onInsertOperator;
  final VoidCallback onEvaluate;
  final bool showEvaluate;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    const ops = <String>['+', '-', '×', '÷'];

    return Row(
      children: [
        for (final op in ops) ...[
          Expanded(
            child: Semantics(
              button: true,
              label: op,
              child: InkWell(
                onTap: () => onInsertOperator(op),
                customBorder: const RoundedSuperellipseBorder(
                  borderRadius: AppRadius.br12,
                ),
                child: Container(
                  constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: palette.accentContainer,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Text(
                    op,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: palette.accentText,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s6),
        ],
        Expanded(
          child: Semantics(
            button: true,
            label: '=',
            child: InkWell(
              onTap: showEvaluate ? onEvaluate : null,
              customBorder: const RoundedSuperellipseBorder(
                borderRadius: AppRadius.br12,
              ),
              child: Container(
                constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
                alignment: Alignment.center,
                decoration: ShapeDecoration(
                  color: showEvaluate ? palette.accent : palette.surface,
                  shape: RoundedSuperellipseBorder(
                    borderRadius: AppRadius.br12,
                    side: showEvaluate
                        ? BorderSide.none
                        : BorderSide(
                            color: palette.border.withValues(alpha: 0.45),
                            width: AppSpacing.hairlineBorder,
                          ),
                  ),
                ),
                child: Text(
                  '=',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: showEvaluate
                            ? palette.onAccent
                            : palette.textTertiary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
