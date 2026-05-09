import 'dart:io';

void main(List<String> args) {
  Map<String, String> EnglishToVietnamese = {
    'Hello': 'Xin chào',
    'Goodbye': 'Tạm biệt',
    'Thank you': 'Cảm ơn'
  };
  EnglishToVietnamese['Yes'] = 'Vâng';
  EnglishToVietnamese['No'] = 'Không';
  EnglishToVietnamese['IT'] = 'Công nghệ thông tin';
  stdout.write("Nhập từ tiếng Anh cần tra: ");
  String tu = stdin.readLineSync()!;
  if (EnglishToVietnamese.containsKey(tu)) {
    print('$tu: ${EnglishToVietnamese[tu]}');
  } else {
    print('Từ "$tu" không tồn tại trong từ điển.');
  }
}