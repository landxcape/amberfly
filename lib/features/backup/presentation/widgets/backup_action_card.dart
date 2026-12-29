import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/shared/widgets/buttons/primary_button.dart';
import 'package:refract_glass/refract_glass.dart';
import 'package:material_ui/material_ui.dart';

class BackupActionCard extends StatelessWidget {
  const BackupActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
    this.isLoading = false,
    this.isDisabled = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;
  final bool isLoading;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return GrainSurface(
      color: palette.surface,
      borderRadius: AppRadius.br20,
      borderSide: BorderSide(
        color: palette.border.withValues(alpha: 0.45),
        width: AppSpacing.hairlineBorder,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: ShapeDecoration(
                    color: palette.accentContainer,
                    shape: const RoundedSuperellipseBorder(
                      borderRadius: AppRadius.br12,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: AppSpacing.iconSm,
                    color: palette.accentText,
                  ),
                ),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Text(
                    title,
                    style: textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              subtitle,
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.s16),
            Semantics(
              button: true,
              label: actionLabel,
              child: SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  label: actionLabel,
                  icon: icon,
                  isLoading: isLoading,
                  onPressed: isDisabled ? null : onAction,
                ),
              ),
            ),
          ],
        ),
    );
  }
}
