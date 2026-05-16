void main() {
  List<Map<String, dynamic>> cart = [
    {"name": "Chuột Logitech", "price": 450000, "quantity": 2},
    {"name": "Bàn phím cơ", "price": 1200000, "quantity": 1},
    {"name": "Lót chuột", "price": 80000, "quantity": 3},
  ];

  int total = cart.fold(0, (sum, item) {
    return sum + (item["price"] * item["quantity"]) as int;
  });

  print("Tổng tiền cần thanh toán: $total VNĐ");
}