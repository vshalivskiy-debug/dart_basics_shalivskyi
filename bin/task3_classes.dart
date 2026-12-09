import 'dart:convert';
import 'package:dart_basics_shalivskyi/models/student.dart';
import 'package:dart_basics_shalivskyi/models/course.dart';
import 'package:dart_basics_shalivskyi/models/university.dart';

void main() {
  print('=== Завдання 3. Класи та ООП ===');

  final student = Student(
    id: 'S001',
    firstName: 'Віталій',
    lastName: 'Шалівський',
    birthDate: DateTime(2005, 1, 1),
  );

  final course = Course(
    id: 'C001',
    name: 'Програмування Dart',
    description: 'Основи програмування',
    credits: 5,
    professor: 'Викладач',
  );

  final university = University(
    name: 'Університет',
  );

  university.addStudent(student);
  university.addCourse(course);

  print('\n=== Інформація про студента ===');
  print(student.toJson());

  print('\n=== Інформація про курс ===');
  print(course.toJson());

  print('\n=== Інформація про університет ===');
  university.printInfo();

  print('\n=== Пошук студента ===');
  print(university.findStudent('S001')?.toJson());

  print('\n=== Пошук курсу ===');
  print(university.findCourse('C001')?.toJson());

  print('\n=== Серіалізація JSON ===');
  final jsonData = jsonEncode(university.toJson());
  print(jsonData);

  print('\n=== Відновлення з JSON ===');
  final restored = University.fromJson(
    jsonDecode(jsonData) as Map<String, dynamic>,
  );
  restored.printInfo();

  print('\nЗавдання 3 завершено!');
}