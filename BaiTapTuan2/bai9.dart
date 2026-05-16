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

void main(List<String> args) {
  randomNumbers().listen(
    (number) {
      if (number > 50) {
        print("Nhận được: $number");
      }
    },
    onDone: () {
      print("Stream đã đóng.");
    },
    onError: (error) {
      print("Lỗi xảy ra: $error");
    }
  );
}