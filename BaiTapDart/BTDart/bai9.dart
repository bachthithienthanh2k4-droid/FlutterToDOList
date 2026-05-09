import 'dart:io';

void main(List<String> args) {
  stdout.write('Nhập số nguyên dương: ');
  int n = int.parse(stdin.readLineSync()!);
  int sum=0;
  for (int i = 1; i <= n; i++) {
    sum += i;
  }
  print('\nTổng các số từ 1 đến $n là: $sum');
}