import 'dart:io';

void main(List<String> args) {
  stdout.write('Nhập số nguyên dương: ');
  int n = int.parse(stdin.readLineSync()!);
  int giaithua = 1;
  for (int i = 2; i <= n; i++) {
    giaithua *= i;
  }
  print('\nGiai thừa của $n là: $giaithua');
}