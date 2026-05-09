class Student {
  int id;
  String name;
  double mathScore;
  double englishScore;

  Student(this.id, this.name, this.mathScore, this.englishScore);
  double averageScore() {
    return (mathScore + englishScore) / 2;
  }
}
void main(List<String> args) {
  List<Student> students = [
    Student(1, 'Thanh', 9.5, 8.0),
    Student(2, 'Linh', 8.0, 9.0),
    Student(3, 'Thái', 7.5, 8.0),
  ];
  for (Student student in students) {
    print('Tên sinh viên: ${student.name}');
    print('Điểm trung bình: ${student.averageScore()}');
  }
}