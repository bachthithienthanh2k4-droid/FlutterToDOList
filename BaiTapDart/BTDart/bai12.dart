import 'dart:io';

double ChuViHinhTron(double r) {
  return (2 * 3.14 * r);
}
double DienTichHinhTron(double r) {
  return (3.14 * r * r);
}
void main(List<String> args) {
  stdout.write('Nhập bán kính hình tròn: ');
  double r = double.parse(stdin.readLineSync()!);
  double chuVi = ChuViHinhTron(r);
  double dienTich = DienTichHinhTron(r);
  print('Chu vi hình tròn: $chuVi');
  print('Diện tích hình tròn: $dienTich');
}