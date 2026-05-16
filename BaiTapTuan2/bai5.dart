void main(List<String> args) {
  List<String> rawCategories = [
  "  Điện thoại ", " Laptop", "điện thoại",
  "Đồ gia dụng", "LAPTOP  ", " Đồ gia dụng "
];
  
  rawCategories = rawCategories.map((category) {
    return category.trim().toLowerCase();
  }).toSet().toList();
  print("Danh sách danh mục sau khi loại bỏ trùng lặp và chuẩn hóa:");
  for (String category in rawCategories) {
    print(category);
  }
}