import 'dart:io';

void main(List<String> args) {
  stdout.write('Nhập năm: ');
  int year = int.parse(stdin.readLineSync()!);
  if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
    print('$year là năm nhuận.');
  } else {
    print('$year không phải là năm nhuận.');
  }
}