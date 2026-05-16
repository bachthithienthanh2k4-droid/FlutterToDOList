import 'dart:async';
import 'dart:math';

Stream<int> randomNumbers() async* {
  Random random = Random();

  while (true) {
    await Future.delayed(Duration(milliseconds: 500));

    int number = random.nextInt(100) + 1;

    yield number;

    if (number % 10 == 0) {
      print("Số $number chia hết cho 10 -> Kết thúc Stream!");
      break;
    }
  }
}

void main() async {
  await for (int number in randomNumbers()) {
    print("Nhận được: $number");
  }

  print("Stream đã đóng.");
}