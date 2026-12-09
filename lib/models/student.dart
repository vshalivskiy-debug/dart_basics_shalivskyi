class Student {
  final String id;
  String firstName;
  String lastName;
  DateTime birthDate;

  final List<String> enrolledCourses;
  final Map<String, double> grades;

  Student({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    List<String>? enrolledCourses,
    Map<String, double>? grades,
  })  : enrolledCourses = enrolledCourses ?? [],
        grades = grades ?? {};

  String get fullName => '$firstName $lastName';

  int get age {
    final now = DateTime.now();
    int result = now.year - birthDate.year;

    if (now.month < birthDate.month ||
        (now.month == birthDate.month &&
            now.day < birthDate.day)) {
      result--;
    }

    return result;
  }

  double get gpa {
    if (grades.isEmpty) return 0.0;

    return grades.values.reduce((a, b) => a + b) /
        grades.length;
  }

  void enrollInCourse(String courseId) {
    if (!enrolledCourses.contains(courseId)) {
      enrolledCourses.add(courseId);
    }
  }

  void addGrade(String courseId, double grade) {
    if (grade < 0 || grade > 100) {
      throw ArgumentError('Некоректна оцінка');
    }

    grades[courseId] = grade;
  }

  List<String> getPassedCourses() {
    return grades.entries
        .where((entry) => entry.value >= 60)
        .map((entry) => entry.key)
        .toList();
  }

  @override
  String toString() {
    return 'Студент: $fullName, вік: $age, '
        'середній бал: ${gpa.toStringAsFixed(2)}';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'birthDate': birthDate.toIso8601String(),
      'enrolledCourses': enrolledCourses,
      'grades': grades,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      enrolledCourses:
          List<String>.from(json['enrolledCourses'] as List),
      grades: (json['grades'] as Map<String, dynamic>)
          .map((key, value) =>
              MapEntry(key, (value as num).toDouble())),
    );
  }
}