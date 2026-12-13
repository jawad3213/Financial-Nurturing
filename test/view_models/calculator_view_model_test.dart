import 'package:flutter_project/view_models/calculator_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CalculatorViewModel', () {
    test('adds decimal values', () {
      final CalculatorViewModel viewModel = CalculatorViewModel();

      viewModel.inputDigit('1');
      viewModel.inputDecimal();
      viewModel.inputDigit('5');
      viewModel.selectOperation(CalculatorOperation.add);
      viewModel.inputDigit('2');
      viewModel.equals();

      expect(viewModel.value, 3.5);
      expect(viewModel.display, '3.5');
    });

    test('supports chained operations', () {
      final CalculatorViewModel viewModel = CalculatorViewModel();

      viewModel.inputDigit('8');
      viewModel.selectOperation(CalculatorOperation.multiply);
      viewModel.inputDigit('5');
      viewModel.selectOperation(CalculatorOperation.subtract);
      viewModel.inputDigit('4');
      viewModel.equals();

      expect(viewModel.value, 36);
    });

    test('handles percent, sign, and backspace', () {
      final CalculatorViewModel viewModel = CalculatorViewModel();

      viewModel.inputDigit('2');
      viewModel.inputDigit('5');
      viewModel.percent();
      expect(viewModel.value, 0.25);

      viewModel.toggleSign();
      expect(viewModel.value, -0.25);

      viewModel.clear();
      viewModel.inputDigit('1');
      viewModel.inputDigit('2');
      viewModel.backspace();
      expect(viewModel.display, '1');
    });

    test('reports division by zero without returning a value', () {
      final CalculatorViewModel viewModel = CalculatorViewModel();

      viewModel.inputDigit('9');
      viewModel.selectOperation(CalculatorOperation.divide);
      viewModel.inputDigit('0');
      viewModel.equals();

      expect(viewModel.display, 'Erreur');
      expect(viewModel.value, isNull);
    });
  });
}
