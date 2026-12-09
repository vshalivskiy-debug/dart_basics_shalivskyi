import 'package:test/test.dart';
import 'package:dart_basics_shalivskyi/utils/calculator.dart';
import 'package:dart_basics_shalivskyi/utils/data_processor.dart';

void main() {
  final calculator = Calculator();
  final processor = DataProcessor();

  group('Тестування калькулятора', () {
    test('Додавання', () {
      expect(calculator.add(5, 3), 8);
    });

    test('Віднімання', () {
      expect(calculator.subtract(10, 4), 6);
    });

    test('Множення', () {
      expect(calculator.multiply(5, 4), 20);
    });

    test('Ділення', () {
      expect(calculator.divide(10, 2), 5);
    });

    test('Ділення на нуль', () {
      expect(
        () => calculator.divide(10, 0),
        throwsArgumentError,
      );
    });
  });

  group('Обробка даних', () {
    test('Фільтрація парних чисел', () {
      expect(processor.filterEven([1, 2, 3, 4]), [2, 4]);
    });

    test('Квадрати чисел', () {
      expect(processor.squareNumbers([1, 2, 3]), [1, 4, 9]);
    });

    test('Сума чисел', () {
      expect(processor.sum([1, 2, 3, 4]), 10);
    });

    test('Середнє значення', () {
      expect(processor.average([2, 4, 6]), 4);
    });

    test('Порожній список', () {
      expect(processor.average([]), 0);
    });
  });
}