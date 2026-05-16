import 'dart:async';

Future<String> downloadHeavyFile() async {
  await Future.delayed(Duration(seconds: 4));
  return "File đã được tải về thành công!";
}
void main(List<String> args) async {
  try {
    String result = await downloadHeavyFile()
        .timeout(Duration(seconds: 2));

    print(result);
  } on TimeoutException {
    print("Tải file thất bại do kết nối quá hạn!");
  } catch (e) {
    print("Lỗi: $e");
  }
}