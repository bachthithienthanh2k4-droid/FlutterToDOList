import 'dart:io';

bool isPrime(int n) {
  if (n <= 1) return false;
  for (int i = 2; i <= n ~/ 2; i++) {
    if (n % i == 0) return false;
  }
  return true;
}
void main(List<String> args) {
 stdout.write('Nhập số nguyên dương: ');
  int n = int.parse(stdin.readLineSync()!);
  print("$n ${isPrime(n) ? 'là số nguyên tố' : 'không phải là số nguyên tố'}"); 
}