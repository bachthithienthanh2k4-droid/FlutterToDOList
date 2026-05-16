void main() {
  List<int> experiences = [2, 5, 1, 8, 4, 7];

  int maxExperience = experiences.reduce((a, b) {
    return a > b ? a : b;
  });

  int minExperience = experiences.reduce((a, b) {
    return a < b ? a : b;
  });

  print("Số năm kinh nghiệm lớn nhất: $maxExperience");
  print("Số năm kinh nghiệm nhỏ nhất: $minExperience");
}