void main() {
  print('=== Dart Functions Demo ===');

  testBasicFunctions();
  testAdvancedFunctions();
  testFunctionalProgramming();
}

// Звичайні функції
int calculateSum(int a, int b) {
  return a + b;
}

double calculateAverage(List<double> numbers) {
  if (numbers.isEmpty) return 0;
  return numbers.reduce((a, b) => a + b) /
      numbers.length;
}

// Іменовані та необов'язкові параметри
String formatName(
  String firstName,
  String lastName, {
  String? middleName,
  bool uppercase = false,
}) {
  String name = '$firstName $lastName';

  if (middleName != null) {
    name = '$firstName $middleName $lastName';
  }

  return uppercase ? name.toUpperCase() : name;
}

// Необов'язковий позиційний параметр
int multiply(int a, [int b = 2]) {
  return a * b;
}

// Рекурсивні функції
int fibonacci(int n) {
  if (n < 0) {
    throw ArgumentError('Число має бути невід’ємним');
  }
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

int factorial(int n) {
  if (n < 0) {
    throw ArgumentError('Число має бути невід’ємним');
  }
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

// Тестування звичайних функцій
void testBasicFunctions() {
  print('\n=== Basic Functions ===');

  print('Сума: ${calculateSum(10, 20)}');
  print('Середнє: ${calculateAverage([10, 20, 30])}');
  print('Множення: ${multiply(5)}');
  print('Множення: ${multiply(5, 3)}');
}

// Тестування розширених функцій
void testAdvancedFunctions() {
  print('\n=== Advanced Functions ===');

  print(formatName('Віталій', 'Шалівський'));

  print(formatName(
    'Віталій',
    'Шалівський',
    uppercase: true,
  ));

  print('Fibonacci(7): ${fibonacci(7)}');
  print('Factorial(5): ${factorial(5)}');
}

// Функція як параметр
int applyOperation(
  int a,
  int b,
  int Function(int, int) operation,
) {
  return operation(a, b);
}

// Замикання
int Function() createCounter() {
  int count = 0;
  return () => ++count;
}

// Функціональне програмування
void testFunctionalProgramming() {
  print('\n=== Functional Programming ===');

  List<int> numbers = [1, 2, 3, 4, 5];

  var squares = numbers.map((n) => n * n).toList();
  print('Map: $squares');

  var even = numbers.where((n) => n.isEven).toList();
  print('Where: $even');

  var sum = numbers.fold<int>(0, (a, b) => a + b);
  print('Fold: $sum');

  print('Operation: ${applyOperation(5, 3, (a, b) => a * b)}');

  var counter = createCounter();
  print('Closure: ${counter()}');
  print('Closure: ${counter()}');
  print('Closure: ${counter()}');
}