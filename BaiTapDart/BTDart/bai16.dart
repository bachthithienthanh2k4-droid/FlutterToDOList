import 'dart:io';

void main(List<String> args) {
  int n = 5;
  List<double> numbers = List<double>.filled(n, 0.0);
  double sum = 0.0;
  for (int i = 0; i < n; i++) {
    numbers[i] = double.parse(stdin.readLineSync()!);
    sum += numbers[i];
  }
  double average = sum / n;
  print('Trung bình cộng của $n số là: $average');

}