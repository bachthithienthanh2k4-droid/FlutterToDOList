import 'dart:io';

void main(List<String> args) {
  stdout.write("Nhập số: ");
  int number = int.parse(stdin.readLineSync()!);
  if (number % 2 == 0) {
    print("$number là số chẵn.");
  } else {
    print("$number là số lẻ.");
  }
}