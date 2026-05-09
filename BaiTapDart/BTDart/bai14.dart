import 'dart:io';

String daonguoc(String str) {
  String reversed = '';
  for (int i = str.length - 1; i >= 0; i--) {
    reversed += str[i];
  }
  return reversed;
}
void main(List<String> args) {
  stdout.write('Nhập một chuỗi: ');
  String input = stdin.readLineSync()!;
  String output = daonguoc(input);
  print('Chuỗi gốc: $input');
  print('Chuỗi đảo ngược: $output');
}