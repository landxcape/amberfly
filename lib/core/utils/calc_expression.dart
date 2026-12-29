import 'package:amberfly/core/utils/money_utils.dart';

/// Evaluates simple inline arithmetic expressions (`+`, `-`, `×`, `÷`, `*`, `/`)
/// using scaled BigInt rational math so values stay free of IEEE-754 float drift.
class CalcExpression {
  const CalcExpression._();

  static bool hasOperator(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return false;
    final body = trimmed.startsWith('-') || trimmed.startsWith('+') ? trimmed.substring(1) : trimmed;
    return body.contains('+') ||
        body.contains('-') ||
        body.contains('×') ||
        body.contains('÷') ||
        body.contains('*') ||
        body.contains('/');
  }

  /// Returns the evaluated amount in integer minor units, or `null` if invalid/div-by-zero.
  static int? evaluateToMinor(String raw, {required int decimalPlaces}) {
    final normalized = raw.replaceAll('×', '*').replaceAll('÷', '/').replaceAll(',', '').replaceAll(' ', '');
    if (normalized.isEmpty) return null;

    final result = _Parser(normalized).parse();
    if (result == null || result.den == BigInt.zero) return null;

    final scale = BigInt.from(10).pow(decimalPlaces < 0 ? 0 : decimalPlaces);
    final scaledNum = result.num * scale;
    final negative = scaledNum.isNegative != result.den.isNegative;
    final absNum = scaledNum.abs();
    final absDen = result.den.abs();

    final quotient = absNum ~/ absDen;
    final remainder = absNum % absDen;
    final rounded = (remainder * BigInt.two >= absDen) ? quotient + BigInt.one : quotient;
    final signed = negative && rounded != BigInt.zero ? -rounded : rounded;
    return signed.toInt();
  }

  /// Evaluates and formats back to a plain API decimal string (e.g. `"125.50"`).
  static String? evaluateToDecimalString(String raw, {required int decimalPlaces}) {
    final minor = evaluateToMinor(raw, decimalPlaces: decimalPlaces);
    if (minor == null) return null;
    return MoneyUtils.toApiDecimalString(minor, decimalPlaces: decimalPlaces);
  }
}

class _Rational {
  _Rational(this.num, this.den);
  final BigInt num;
  final BigInt den;

  _Rational operator +(_Rational o) => _reduce(num * o.den + o.num * den, den * o.den);
  _Rational operator -(_Rational o) => _reduce(num * o.den - o.num * den, den * o.den);
  _Rational operator *(_Rational o) => _reduce(num * o.num, den * o.den);
  _Rational? operator /(_Rational o) {
    if (o.num == BigInt.zero) return null;
    return _reduce(num * o.den, den * o.num);
  }

  static _Rational _reduce(BigInt n, BigInt d) {
    if (d == BigInt.zero) return _Rational(BigInt.zero, BigInt.zero);
    if (n == BigInt.zero) return _Rational(BigInt.zero, BigInt.one);
    final g = n.abs().gcd(d.abs());
    final sign = d.isNegative ? -BigInt.one : BigInt.one;
    return _Rational((n ~/ g) * sign, (d ~/ g) * sign);
  }
}

class _Parser {
  _Parser(this.s);
  final String s;
  int pos = 0;

  _Rational? parse() {
    final value = _parseExpr();
    if (value == null || pos != s.length) return null;
    return value;
  }

  _Rational? _parseExpr() {
    var left = _parseTerm(allowLeadingUnary: true);
    if (left == null) return null;
    while (pos < s.length) {
      final ch = s[pos];
      if (ch != '+' && ch != '-') break;
      pos++;
      final right = _parseTerm();
      if (right == null) return null;
      left = ch == '+' ? left! + right : left! - right;
    }
    return left;
  }

  _Rational? _parseTerm({bool allowLeadingUnary = false}) {
    var left = _parseFactor(allowUnary: allowLeadingUnary);
    if (left == null) return null;
    while (pos < s.length) {
      final ch = s[pos];
      if (ch != '*' && ch != '/') break;
      pos++;
      final right = _parseFactor();
      if (right == null) return null;
      left = ch == '*' ? left! * right : left! / right;
      if (left == null) return null;
    }
    return left;
  }

  _Rational? _parseFactor({bool allowUnary = false}) {
    var negative = false;
    if (allowUnary && pos < s.length && (s[pos] == '+' || s[pos] == '-')) {
      negative = s[pos] == '-';
      pos++;
    }
    final start = pos;
    var hasDot = false;
    while (pos < s.length) {
      final code = s.codeUnitAt(pos);
      if (code >= 48 && code <= 57) {
        pos++;
      } else if (code == 46 && !hasDot) {
        hasDot = true;
        pos++;
      } else {
        break;
      }
    }
    if (pos == start) return null;
    final token = s.substring(start, pos);
    if (token == '.') return null;
    final parts = token.split('.');
    final whole = parts[0].isEmpty ? '0' : parts[0];
    final frac = parts.length == 2 ? parts[1] : '';
    final digits = '$whole$frac';
    final n = BigInt.tryParse(digits);
    if (n == null) return null;
    final d = BigInt.from(10).pow(frac.length);
    return _Rational(negative ? -n : n, d);
  }
}
