class Student {
  String name;
  double score;

  Student({
    required this.name,
    required this.score,
  });

  factory Student.fromMap(Map<String, dynamic> map) {
    return Student(
      name: map['name'],
      score: map['score'].toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'score': score,
    };
  }
}

class ClassRoom {
  String classId;
  List<Student> students;

  ClassRoom({
    required this.classId,
    required this.students,
  });

  factory ClassRoom.fromMap(Map<String, dynamic> map) {
    return ClassRoom(
      classId: map['class_id'],

      students: (map['students'] as List)
          .where((student) => student['score'] >= 5.0)
          .map((student) => Student.fromMap(student))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'class_id': classId,
      'students': students.map((s) => s.toMap()).toList(),
    };
  }
}

void main() {
  Map<String, dynamic> jsonData = {
    "class_id": "IT_K46",
    "students": [
      {"name": "Thái", "score": 8.5},
      {"name": "Bảo", "score": 4.0},
      {"name": "An", "score": 7.5}
    ]
  };

  ClassRoom classroom = ClassRoom.fromMap(jsonData);

  print("Mã lớp: ${classroom.classId}");
  print("Danh sách học sinh đạt:");

  for (Student s in classroom.students) {
    print("${s.name} - ${s.score}");
  }
}