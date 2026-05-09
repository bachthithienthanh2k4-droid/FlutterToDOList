import 'dart:ffi';
import 'dart:io';

void main(List<String> args) {
  double a = 5.5;
  double b = 2.3;
  double sum = a + b;
  print("Tổng của $a và $b là: $sum");
  double hieu = a - b;
  print("Hiệu của $a và $b là: $hieu");
  double tich = a * b;
  print("Tích của $a và $b là: $tich");
  double chia = a / b;
  print("Thương của $a và $b là: $chia");
  int thuong = a ~/ b;
  print("Phần nguyên của $a chia cho $b là: $thuong");

   stdout.write("Nhập số c và d: ");
  double c = double.parse(stdin.readLineSync()!);
  double d = double.parse(stdin.readLineSync()!);
  double tong1 = c + d;
  print("Tổng của $c và $d là: $tong1");
  double hieu1 = c - d;
  print("Hiệu của $c và $d là: $hieu1");
  double tich1 = c * d;
  print("Tích của $c và $d là: $tich1");
  double chia1 = c / d;
  print("Thương của $c và $d là: $chia1");
  int thuong1 = c ~/ d;
  print("Phần nguyên của $c chia cho $d là: $thuong1");
  
}