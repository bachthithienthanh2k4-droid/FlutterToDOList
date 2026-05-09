import 'dart:io';

void main(List<String> args) {
  stdout.write("Nhập 3 số x, y, z: ");
  int x = int.parse(stdin.readLineSync()!);
  int y = int.parse(stdin.readLineSync()!);
  int z = int.parse(stdin.readLineSync()!);
  int max = x;
  if (y > max) {
    max = y;
  }
  if (z > max) {
    max = z;
  }
  print("Số lớn nhất trong 3 số $x, $y, $z là: $max");
}