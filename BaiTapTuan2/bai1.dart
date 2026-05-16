void main(List<String> args) {
  List<int> numbers = [1,2,3,4,5,6,7,8,9,10];

  List<String> evenOdd = [];

  for (int i in numbers) {
    if (i % 2 == 0) {
      evenOdd.add("Số chẵn sau nhân đôi là: ${i * 2}");
    }
  }

  for (String result in evenOdd) {
    print(result);
  }
}