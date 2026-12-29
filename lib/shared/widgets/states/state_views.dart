import 'dart:async';

import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_motion.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:amberfly/core/utils/money_utils.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a monetary amount with tabular figures and optional semantic sign/color.
/// Always paired with explicit sign or label — never color-only.
class AmountText extends StatelessWidget {
  const AmountText({
    super.key,
    required this.amountMinor,
    required this.currencyCode,
    required this.currencySymbol,
    required this.decimalPlaces,
    this.transactionType,
    this.showSign = false,
    this.obscured = false,
    this.obscuredText = '••••••',
    this.style,
    this.useSemanticColor = false,
    this.maxLines = 1,
  });

  final int amountMinor;
  final String currencyCode;
  final String currencySymbol;
  final int decimalPlaces;
  final String? transactionType;
  final bool showSign;
  final bool obscured;
  final String obscuredText;
  final TextStyle? style;
  final bool useSemanticColor;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final rawFormatted = obscured
        ? obscuredText
        : (transactionType != null
            ? MoneyUtils.formatTransaction(
                amountMinor,
                type: transactionType!,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                decimalPlaces: decimalPlaces,
              )
            : MoneyUtils.format(
                amountMinor,
                currencyCode: currencyCode,
                currencySymbol: currencySymbol,
                decimalPlaces: decimalPlaces,
                showSign: showSign,
              ));

    // Use typographic minus sign (−) and transfer glyph (⇄) in display text.
    final formatted = obscured
        ? rawFormatted
        : (transactionType == 'transfer'
            ? '⇄ $rawFormatted'
            : rawFormatted.replaceFirst(RegExp(r'^-'), '−'));

    final semanticColor = !useSemanticColor
        ? null
        : switch (transactionType) {
            'deposit' => palette.incomeText,
            'withdrawal' => palette.expenseText,
            'transfer' => palette.transferText,
            _ => amountMinor < 0 ? palette.expenseText : palette.textPrimary,
          };

    final baseStyle = style ?? Theme.of(context).textTheme.titleMedium ?? const TextStyle();
    return Text(
      formatted,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: AppTextTheme.tabular(
        semanticColor != null ? baseStyle.copyWith(color: semanticColor) : baseStyle,
      ),
    );
  }
}

/// Calm empty state with clear next action.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: AppSpacing.iconXl,
                color: palette.textSecondary,
              ),
              const SizedBox(height: AppSpacing.s16),
              Text(title, style: textTheme.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.s8),
              Text(message, style: textTheme.bodyMedium, textAlign: TextAlign.center),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: AppSpacing.s20),
                FilledButton(onPressed: onAction, child: Text(actionLabel!)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Calm error state surfacing typed AppError message and retry control.
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    required this.title,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: AppSpacing.iconXl,
                color: palette.expense,
              ),
              const SizedBox(height: AppSpacing.s16),
              Text(title, style: textTheme.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.s8),
              Text(message, style: textTheme.bodyMedium, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.s20),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: AppSpacing.iconSm),
                label: Text(retryLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Delays showing a spinner by ~300ms so fast local Drift queries feel instant.
class DelayedLoadingView extends StatefulWidget {
  const DelayedLoadingView({super.key, this.semanticLabel});

  final String? semanticLabel;

  @override
  State<DelayedLoadingView> createState() => _DelayedLoadingViewState();
}

class _DelayedLoadingViewState extends State<DelayedLoadingView> {
  final ValueNotifier<bool> _visible = ValueNotifier<bool>(false);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppMotion.spinnerDelay, () {
      if (mounted) _visible.value = true;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _visible.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _visible,
      builder: (context, visible, _) {
        if (!visible) return const SizedBox.shrink();
        return Center(
          child: Semantics(
            label: widget.semanticLabel,
            child: const CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
