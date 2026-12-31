import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_colors.dart';
import 'package:amberfly/core/theme/app_theme.dart';
import 'package:amberfly/shared/widgets/sync_status_pill.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final themes = <String, ThemeData>{
    'light': AppTheme.lightFor('nordic'),
    'dark': AppTheme.darkFor('nordic'),
  };

  for (final entry in themes.entries) {
    testWidgets(
      'SyncStatusPill text and icon meet >=4.5:1 contrast in ${entry.key} theme',
      (tester) async {
        final theme = entry.value;
        final palette = theme.extension<AmberflyThemeExtension>()!;

        for (final kind in SyncBadgeKind.values) {
          final label = 'status_${kind.name}';
          await tester.pumpWidget(
            MaterialApp(
              theme: theme,
              home: Scaffold(
                body: Center(
                  child: SyncStatusPill(
                    kind: kind,
                    label: label,
                    semanticHint: 'Open sync queue',
                    onTap: () {},
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final text = tester.widget<Text>(find.text(label));
          final icon = tester.widget<Icon>(find.byType(Icon));
          final textColor = text.style?.color;
          final iconColor = icon.color;

          expect(textColor, isNotNull, reason: '${entry.key}/${kind.name} text');
          expect(iconColor, isNotNull, reason: '${entry.key}/${kind.name} icon');

          final textRatio = AppColors.contrastRatio(textColor!, palette.bg);
          final iconRatio = AppColors.contrastRatio(iconColor!, palette.bg);

          expect(
            textRatio,
            greaterThanOrEqualTo(4.5),
            reason:
                '${entry.key}/${kind.name} text ratio $textRatio < 4.5',
          );
          expect(
            iconRatio,
            greaterThanOrEqualTo(4.5),
            reason:
                '${entry.key}/${kind.name} icon ratio $iconRatio < 4.5',
          );
        }
      },
    );
  }
}
