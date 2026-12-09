void main() {
  print('=== Завдання 4. Колекції ===');

  testList();
  testSet();
  testMap();
  testCollectionOperations();

  print('\nЗавдання 4 завершено!');
}

void testList() {
  print('\n=== List ===');

  List<int> numbers = [10, 20, 30, 40, 50];

  numbers.add(60);
  numbers.remove(20);

  print('Список: $numbers');
  print('Перший елемент: ${numbers.first}');
  print('Останній елемент: ${numbers.last}');
  print('Кількість: ${numbers.length}');

  numbers.sort();
  print('Сортування: $numbers');
  print('Зворотний порядок: ${numbers.reversed.toList()}');
}

void testSet() {
  print('\n=== Set ===');

  Set<String> languages = {'Dart', 'Java', 'Python'};

  languages.add('C++');
  languages.add('Dart');

  print('Множина: $languages');
  print('Містить Dart: ${languages.contains('Dart')}');

  Set<String> other = {'Dart', 'JavaScript'};

  print('Об’єднання: ${languages.union(other)}');
  print('Перетин: ${languages.intersection(other)}');
  print('Різниця: ${languages.difference(other)}');
}

void testMap() {
  print('\n=== Map ===');

  Map<String, int> grades = {
    'Dart': 95,
    'Математика': 85,
    'Англійська': 90,
  };

  grades['Програмування'] = 100;

  print('Оцінки: $grades');
  print('Предмети: ${grades.keys.toList()}');
  print('Бали: ${grades.values.toList()}');

  grades.forEach((subject, grade) {
    print('$subject: $grade');
  });

  double average =
      grades.values.reduce((a, b) => a + b) / grades.length;

  print('Середній бал: $average');
}

void testCollectionOperations() {
  print('\n=== Операції з колекціями ===');

  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  print('Початковий список: $numbers');
  print('Парні: ${numbers.where((n) => n.isEven).toList()}');
  print('Непарні: ${numbers.where((n) => n.isOdd).toList()}');
  print('Квадрати: ${numbers.map((n) => n * n).toList()}');
  print('Сума: ${numbers.reduce((a, b) => a + b)}');
  print('Усі додатні: ${numbers.every((n) => n > 0)}');
  print('Є число більше 5: ${numbers.any((n) => n > 5)}');

  List<int> combined = [...numbers, 11, 12];
  print('Розширений список: $combined');
}