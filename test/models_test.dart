import 'package:test/test.dart';
import 'package:dart_basics_shalivskyi/models/student.dart';
import 'package:dart_basics_shalivskyi/models/course.dart';
import 'package:dart_basics_shalivskyi/models/university.dart';

void main() {
  test('Створення студента', () {
    final student = Student(
      id: 'S001',
      firstName: 'Віталій',
      lastName: 'Шалівський',
      birthDate: DateTime(2005, 1, 1),
    );

    expect(student.id, 'S001');
    expect(student.firstName, 'Віталій');
  });

  test('Створення курсу', () {
    final course = Course(
      id: 'C001',
      name: 'Програмування Dart',
      description: 'Основи програмування',
      credits: 5,
      professor: 'Викладач',
    );

    expect(course.id, 'C001');
    expect(course.credits, 5);
  });

  test('Серіалізація студента JSON', () {
    final student = Student(
      id: 'S002',
      firstName: 'Іван',
      lastName: 'Петренко',
      birthDate: DateTime(2005, 1, 1),
    );

    final restored = Student.fromJson(student.toJson());

    expect(restored.id, student.id);
    expect(restored.firstName, student.firstName);
  });

  test('Створення університету', () {
    final university = University(name: 'Університет');

    expect(university.name, 'Університет');
  });
}