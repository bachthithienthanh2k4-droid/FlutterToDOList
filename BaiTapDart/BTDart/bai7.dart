import 'dart:io';

void main(List<String> args) {
  stdout.write('Nhập số ký tự: ');
  String input = stdin.readLineSync()!;
  input = input.toUpperCase();
  switch (input) {
    case 'A':
      print('$input: Xuất sắc.');
    case 'B':
      print('$input: Giỏi.');
    case 'C':
      print('$input: Khá.');
    case 'D':
      print('$input: Trung bình.');
    case 'F':
      print('$input: Yếu.');
      break;
    default:
      print('$input không xác định.');
  }
}