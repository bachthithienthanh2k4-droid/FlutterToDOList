class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double calculateArea() {
    return width * height;
  }
  double calculatePerimeter() {
    return 2 * (width + height);
  }
}
void main(List<String> args) {
  Rectangle rect = Rectangle(5, 3);
  print('Diện tích hình chữ nhật: ${rect.calculateArea()}');
  print('Chu vi hình chữ nhật: ${rect.calculatePerimeter()}');
}