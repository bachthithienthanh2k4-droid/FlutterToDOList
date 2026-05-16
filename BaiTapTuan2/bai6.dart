Future<double> fetchExchangeRate(String currency) async {
  await Future.delayed(Duration(milliseconds: 1500));

  if (currency == "USD") {
    return 25400.0;
  } else if (currency == "VND") {
    throw Exception("Không cần quy đổi tiền Việt!");
  } else {
    throw Exception("Mã tiền tệ không hợp lệ!");
  }
}

void main(List<String> args) async {
  try {
    double rate = await fetchExchangeRate("USD");
    print("Tỷ giá USD -> VND: $rate");
  } catch (e) {
    print("Lỗi: $e");
  }

  try {
    double rate = await fetchExchangeRate("VND");
    print("Tỷ giá: $rate");
  } catch (e) {
    print("Lỗi: $e");
  }
}