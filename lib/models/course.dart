class Course {
  final String id;
  String name;
  String description;
  int credits;
  String professor;

  final List<String> students = [];

  Course({
    required this.id,
    required this.name,
    required this.description,
    required this.credits,
    required this.professor,
  });

  int get studentCount => students.length;

  void addStudent(String studentId) {
    if (!students.contains(studentId)) {
      students.add(studentId);
    }
  }

  void removeStudent(String studentId) {
    students.remove(studentId);
  }

  @override
  String toString() {
    return 'Курс: $name\n'
        'Опис: $description\n'
        'Кредити: $credits\n'
        'Викладач: $professor\n'
        'Кількість студентів: $studentCount';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'credits': credits,
      'professor': professor,
      'students': students,
    };
  }

  factory Course.fromJson(Map<String, dynamic> json) {
    final course = Course(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      credits: json['credits'] as int,
      professor: json['professor'] as String,
    );

    course.students.addAll(
      List<String>.from(json['students'] as List),
    );

    return course;
  }
}