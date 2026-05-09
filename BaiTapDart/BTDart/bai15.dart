void main(List<String> args) {
  List<int> numbers = [5, 2, 9, 1, 5, 6];
  int max = numbers[0];
  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] > max) {
      max = numbers[i];
    }
  }
  int min = numbers[0];
  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] < min) {
      min = numbers[i];
    }
  }
  print('Số lớn nhất trong mảng là: $max');
  print('Số nhỏ nhất trong mảng là: $min');
}