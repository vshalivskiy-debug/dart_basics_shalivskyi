import 'dart:io';
import 'dart:math';

void main() {
  print('=== Калькулятор Dart ===');

  stdout.write('Введіть перше число: ');
  double? a = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Введіть друге число: ');
  double? b = double.tryParse(stdin.readLineSync() ?? '');

  if (a == null || b == null) {
    print('Помилка: введіть коректні числа!');
    return;
  }

  print('\n=== Результати обчислень ===');

  print('Додавання: $a + $b = ${a + b}');
  print('Віднімання: $a - $b = ${a - b}');
  print('Множення: $a * $b = ${a * b}');

  if (b != 0) {
    print('Ділення: $a / $b = ${a / b}');
    print('Залишок від ділення: ${a % b}');
  } else {
    print('Ділити на нуль не можна!');
  }

  print('Піднесення до степеня: ${pow(a, b)}');
  print('Максимальне число: ${max(a, b)}');
  print('Мінімальне число: ${min(a, b)}');

  print('\nРоботу калькулятора завершено!');
}