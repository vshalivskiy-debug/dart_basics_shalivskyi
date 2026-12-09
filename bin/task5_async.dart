import 'dart:async';
import 'dart:io';
import 'dart:convert';

import 'package:dart_basics_shalivskyi/models/student.dart';

Future<String> fetchStudentData(String studentId) async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Дані студента $studentId отримано';
}

Future<List<Student>> loadStudentsFromFile(
  String filename,
) async {
  final file = File(filename);
  final content = await file.readAsString();
  final data = jsonDecode(content) as List;

  return data
      .map((item) =>
          Student.fromJson(item as Map<String, dynamic>))
      .toList();
}

Future<void> saveStudentsToFile(
  List<Student> students,
  String filename,
) async {
  final file = File(filename);
  await file.parent.create(recursive: true);

  final data = students.map((s) => s.toJson()).toList();

  await file.writeAsString(
    const JsonEncoder.withIndent('  ').convert(data),
  );
}

Stream<Student> studentStream() async* {
  for (int i = 1; i <= 3; i++) {
    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    yield Student(
      id: 'S00$i',
      firstName: 'Студент',
      lastName: '$i',
      birthDate: DateTime(2005, 1, 1),
    );
  }
}

Future<void> demonstrateFutures() async {
  print('\n=== Future та async/await ===');

  final stopwatch = Stopwatch()..start();

  for (int i = 1; i <= 3; i++) {
    print(await fetchStudentData('S00$i'));
  }

  stopwatch.stop();
  print('Послідовно: ${stopwatch.elapsedMilliseconds} мс');

  stopwatch.reset();
  stopwatch.start();

  final results = await Future.wait([
    fetchStudentData('S001'),
    fetchStudentData('S002'),
    fetchStudentData('S003'),
  ]);

  stopwatch.stop();

  for (final result in results) {
    print(result);
  }

  print('Паралельно: ${stopwatch.elapsedMilliseconds} мс');

  print('\n=== Обробка помилок ===');

  try {
    await fetchStudentData('S004').timeout(
      const Duration(milliseconds: 100),
    );
  } on TimeoutException {
    print('Помилка: перевищено час очікування');
  }
}

Future<void> demonstrateStreams() async {
  print('\n=== Stream ===');

  await studentStream().listen((student) {
    print('Отримано студента: ${student.id}');
  }).asFuture<void>();

  print('\n=== Перетворення Stream ===');

  await for (final id in studentStream()
      .map((student) => student.id)) {
    print('ID студента: $id');
  }
}

Future<void> demonstrateFileOperations() async {
  print('\n=== Робота з JSON-файлами ===');

  try {
    final students = await studentStream().toList();

    await saveStudentsToFile(
      students,
      'data/students.json',
    );

    print('JSON-файл успішно створено');

    final loaded = await loadStudentsFromFile(
      'data/students.json',
    );

    print('Завантажено студентів: ${loaded.length}');

    final processed = await Future.wait(
      loaded.map((student) async {
        await Future.delayed(
          const Duration(milliseconds: 200),
        );
        print('Оброблено: ${student.id}');
        return student;
      }),
    );

    await saveStudentsToFile(
      processed,
      'data/processed_students.json',
    );

    print('Результати успішно збережено');
  } catch (error) {
    print('Помилка роботи з файлом: $error');
  }
}

Future<void> main() async {
  print('=== Завдання 5. Асинхронне програмування ===');

  await demonstrateFutures();
  await demonstrateStreams();
  await demonstrateFileOperations();

  print('\nЗавдання 5 завершено!');
}