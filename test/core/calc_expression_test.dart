import 'package:amberfly/core/utils/calc_expression.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CalcExpression', () {
    test('detects operators cleanly', () {
      expect(CalcExpression.hasOperator('123.45'), isFalse);
      expect(CalcExpression.hasOperator('-10.00'), isFalse);
      expect(CalcExpression.hasOperator('100+50'), isTrue);
      expect(CalcExpression.hasOperator('250×2'), isTrue);
      expect(CalcExpression.hasOperator('100÷4'), isTrue);
    });

    test('evaluates arithmetic accurately with integer minor units', () {
      expect(CalcExpression.evaluateToMinor('100+50.25', decimalPlaces: 2), 15025);
      expect(CalcExpression.evaluateToMinor('200-49.50', decimalPlaces: 2), 15050);
      expect(CalcExpression.evaluateToMinor('10+5×2', decimalPlaces: 2), 2000);
      expect(CalcExpression.evaluateToMinor('100÷3', decimalPlaces: 2), 3333);
      expect(CalcExpression.evaluateToDecimalString('100÷4+10.5', decimalPlaces: 2), '35.50');
    });

    test('returns null on division by zero or malformed expressions', () {
      expect(CalcExpression.evaluateToMinor('100÷0', decimalPlaces: 2), isNull);
      expect(CalcExpression.evaluateToMinor('12++3', decimalPlaces: 2), isNull);
      expect(CalcExpression.evaluateToMinor('', decimalPlaces: 2), isNull);
    });
  });
}
