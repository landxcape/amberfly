import 'package:amberfly/core/theme/amberfly_theme_extension.dart';
import 'package:amberfly/core/theme/app_radius.dart';
import 'package:amberfly/core/theme/app_spacing.dart';
import 'package:amberfly/core/theme/app_text_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Embedded 4×4 calculator keypad matching MyMoney muscle memory:
/// `[+, 7, 8, 9]`, `[-, 4, 5, 6]`, `[×, 1, 2, 3]`, `[÷, 0, ., =]`.
/// Keeps entry fast without invoking the system keyboard.
class CalculatorKeypad extends StatelessWidget {
  const CalculatorKeypad({
    super.key,
    required this.onDigit,
    required this.onOperator,
    required this.onDecimal,
    required this.onEquals,
    this.enabled = true,
  });

  final ValueChanged<String> onDigit;
  final ValueChanged<String> onOperator;
  final VoidCallback onDecimal;
  final VoidCallback onEquals;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              _opKey('+', 'transactions.calc_add'.tr()),
              _digitKey('7'),
              _digitKey('8'),
              _digitKey('9'),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        Expanded(
          child: Row(
            children: [
              _opKey('-', 'transactions.calc_subtract'.tr()),
              _digitKey('4'),
              _digitKey('5'),
              _digitKey('6'),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        Expanded(
          child: Row(
            children: [
              _opKey('×', 'transactions.calc_multiply'.tr()),
              _digitKey('1'),
              _digitKey('2'),
              _digitKey('3'),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        Expanded(
          child: Row(
            children: [
              _opKey('÷', 'transactions.calc_divide'.tr()),
              _digitKey('0'),
              _actionKey(
                label: '.',
                semanticLabel: 'transactions.calc_decimal'.tr(),
                onTap: onDecimal,
              ),
              _equalsKey(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _digitKey(String digit) {
    return _KeypadButton(
      label: digit,
      semanticLabel: digit,
      kind: _KeyKind.digit,
      onTap: enabled ? () => onDigit(digit) : null,
    );
  }

  Widget _opKey(String symbol, String semanticLabel) {
    return _KeypadButton(
      label: symbol,
      semanticLabel: semanticLabel,
      kind: _KeyKind.operator,
      onTap: enabled ? () => onOperator(symbol) : null,
    );
  }

  Widget _actionKey({
    required String label,
    required String semanticLabel,
    required VoidCallback onTap,
  }) {
    return _KeypadButton(
      label: label,
      semanticLabel: semanticLabel,
      kind: _KeyKind.digit,
      onTap: enabled ? onTap : null,
    );
  }

  Widget _equalsKey() {
    return _KeypadButton(
      label: '=',
      semanticLabel: 'transactions.calc_equals'.tr(),
      kind: _KeyKind.equals,
      onTap: enabled ? onEquals : null,
    );
  }
}

enum _KeyKind { digit, operator, equals }

class _KeypadButton extends StatelessWidget {
  const _KeypadButton({
    required this.label,
    required this.semanticLabel,
    required this.kind,
    this.onTap,
  });

  final String label;
  final String semanticLabel;
  final _KeyKind kind;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AmberflyThemeExtension.of(context);
    final textTheme = Theme.of(context).textTheme;

    final bgColor = switch (kind) {
      _KeyKind.digit => palette.surface,
      _KeyKind.operator => palette.accentContainer,
      _KeyKind.equals => palette.accent,
    };

    final fgColor = switch (kind) {
      _KeyKind.digit => palette.textPrimary,
      _KeyKind.operator => palette.accentText,
      _KeyKind.equals => palette.onAccent,
    };

    final borderSide = kind == _KeyKind.digit
        ? BorderSide(
            color: palette.border.withValues(alpha: 0.45),
            width: AppSpacing.hairlineBorder,
          )
        : BorderSide.none;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
        child: Semantics(
          button: true,
          enabled: onTap != null,
          label: semanticLabel,
          child: Material(
            color: bgColor,
            shape: RoundedSuperellipseBorder(
              borderRadius: AppRadius.br16,
              side: borderSide,
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap == null
                  ? null
                  : () {
                      HapticFeedback.selectionClick();
                      onTap!();
                    },
              customBorder: const RoundedSuperellipseBorder(
                borderRadius: AppRadius.br16,
              ),
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.minTouchTarget,
                  minWidth: AppSpacing.minTouchTarget,
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: AppTextTheme.tabular(
                    (textTheme.headlineMedium ?? const TextStyle()).copyWith(
                      color: fgColor,
                      fontWeight: kind == _KeyKind.digit
                          ? FontWeight.w500
                          : FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
