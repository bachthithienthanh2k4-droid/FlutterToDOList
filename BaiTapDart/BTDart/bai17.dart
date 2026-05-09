import 'dart:io';

void main(List<String> args) {
  int n = 5;
  List<int> numbers = List<int>.filled(n, 0);
  List<int> chiahetcho3 = List<int>.filled(n, 0);
  int s=0;
  for (int i = 0; i < n; i++) {
    numbers[i] = int.parse(stdin.readLineSync()!);
    if (numbers[i] % 3 == 0) {
      chiahetcho3[s] = numbers[i];
      s++;
    }
  }
  print('Các số chia hết cho 3 là:');
  for (int i = 0; i < s; i++) {
    print(chiahetcho3[i]);
  }
}