Future<String> fetchProfile() async {
  await Future.delayed(Duration(seconds: 1));
  return "Thông tin cá nhân";
}
Future<String> fetchNotifications() async {
  await Future.delayed(Duration(seconds: 2));
  return "Thông báo mới";
}
Future<String> fetchSettings() async {
  await Future.delayed(Duration(milliseconds: 1500));
  return "Cài đặt hệ thống";
}
void main(List<String> args) {
  Future.wait([
    fetchProfile(),
    fetchNotifications(),
    fetchSettings()
  ]).then((results) {
    print("Kết quả từ fetchProfile: ${results[0]}");
    print("Kết quả từ fetchNotifications: ${results[1]}");
    print("Kết quả từ fetchSettings: ${results[2]}");
  }).catchError((error) {
    print("Lỗi xảy ra: $error");
  });
}