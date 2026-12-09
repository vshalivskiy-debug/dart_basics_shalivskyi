void main() {
  print('=== Dart Variables & Types Demo ===');

  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();
}

void demonstrateNumbers() {
  print('\n=== Числа та калькулятор ===');

  int a = 20;
  double b = 5.0;
  num c = 10;

  print('int: $a');
  print('double: $b');
  print('num: $c');

  print('Додавання: ${a + b}');
  print('Віднімання: ${a - b}');
  print('Множення: ${a * b}');
  print('Ділення: ${a / b}');
  print('Цілочисельне ділення: ${a ~/ b}');
  print('Остача: ${a % b}');

  print('Перетворення в int: ${b.toInt()}');
  print('Перетворення в double: ${a.toDouble()}');
  print('Перетворення рядка: ${int.parse("100")}');
}

void demonstrateStrings() {
  print('\n=== Рядки ===');

  String firstName = 'Віталій';
  String lastName = 'Шалівський';
  String fullName = '$firstName $lastName';

  print('Студент: $fullName');
  print('Довжина: ${fullName.length}');
  print('Верхній регістр: ${fullName.toUpperCase()}');
  print('Нижній регістр: ${fullName.toLowerCase()}');
  print('Заміна: ${fullName.replaceAll(" ", "_")}');
  print('Слова: ${fullName.split(" ")}');
  print('Пошук: ${fullName.contains(firstName)}');

  String multiline = '''
Вивчення мови Dart.
Практична робота.
Основи програмування.
''';

  print(multiline);
  print('Перший рядок\nДругий рядок');
  print('Ім’я:\t$firstName');
}

void demonstrateBooleans() {
  print('\n=== Логічні типи ===');

  bool isStudent = true;
  bool isTeacher = false;

  print('AND: ${isStudent && isTeacher}');
  print('OR: ${isTeacher || isStudent}');
  print('NOT: ${!isStudent}');

  int a = 10;
  int b = 5;

  print('a > b: ${a > b}');
  print('a == b: ${a == b}');
  print('a != b: ${a != b}');

  String result = a > b ? 'Більше' : 'Менше';
  print(result);
}

void demonstrateCollections() {
  print('\n=== Колекції ===');

  List<int> numbers = [1, 2, 3, 4, 5];
  numbers.add(6);
  numbers.remove(2);

  print('List: $numbers');
  print('Кількість: ${numbers.length}');
  print('Перший елемент: ${numbers.first}');

  Set<String> subjects = {'Dart', 'Flutter', 'C++'};
  subjects.add('Python');

  print('Set: $subjects');
  print('Містить Dart: ${subjects.contains("Dart")}');

  Map<String, int> grades = {
    'Dart': 95,
    'Flutter': 90,
  };

  grades['Python'] = 85;

  print('Map: $grades');
  print('Оцінка Dart: ${grades["Dart"]}');
  print('Ключі: ${grades.keys}');
}

void demonstrateNullSafety() {
  print('\n=== Null Safety ===');

  String? name;
  print(name ?? 'Ім’я не задано');

  name ??= 'Віталій';
  print(name);
  print('Довжина: ${name.length}');

  String? optionalText = getOptionalText();
  print('Довжина: ${optionalText?.length ?? 0}');

  late String university;
  university = 'Університет';
  print(university);

  showStudent(name: name);
}

String? getOptionalText() {
  return null;
}

void showStudent({required String name}) {
  print('Студент: $name');
}