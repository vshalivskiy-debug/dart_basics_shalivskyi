import 'student.dart';
import 'course.dart';

class University {
  final String name;
  final List<Student> students = [];
  final List<Course> courses = [];

  University({required this.name});

  void addStudent(Student student) {
    students.add(student);
  }

  void addCourse(Course course) {
    courses.add(course);
  }

  Student? findStudent(String id) {
    for (final student in students) {
      if (student.id == id) {
        return student;
      }
    }
    return null;
  }

  Course? findCourse(String id) {
    for (final course in courses) {
      if (course.id == id) {
        return course;
      }
    }
    return null;
  }

  void printInfo() {
    print('Університет: $name');
    print('Кількість студентів: ${students.length}');
    print('Кількість курсів: ${courses.length}');
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'students': students.map((s) => s.toJson()).toList(),
      'courses': courses.map((c) => c.toJson()).toList(),
    };
  }

  factory University.fromJson(Map<String, dynamic> json) {
    final university = University(
      name: json['name'] as String,
    );

    for (final student in json['students'] as List) {
      university.addStudent(
        Student.fromJson(student as Map<String, dynamic>),
      );
    }

    for (final course in json['courses'] as List) {
      university.addCourse(
        Course.fromJson(course as Map<String, dynamic>),
      );
    }

    return university;
  }
}