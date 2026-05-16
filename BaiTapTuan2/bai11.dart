import 'dart:convert';

class Product {
  String id;
  String name;
  double price;
  bool isAvailable;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.isAvailable,
  });

  // Chuyển object -> Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'isAvailable': isAvailable,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'].toDouble(),
      isAvailable: map['isAvailable'],
    );
  }

  String toJson() {
    return jsonEncode(toMap());
  }

  factory Product.fromJson(String source) {
    return Product.fromMap(jsonDecode(source));
  }
}

void main() {
  Product product = Product(
    id: "P001",
    name: "Chuột Logitech",
    price: 450000,
    isAvailable: true,
  );

  String jsonString = product.toJson();

  print("JSON String:");
  print(jsonString);

  Product newProduct = Product.fromJson(jsonString);

  print("\nDữ liệu sau khi khôi phục:");
  print("ID: ${newProduct.id}");
  print("Tên: ${newProduct.name}");
  print("Giá: ${newProduct.price}");
  print("Còn hàng: ${newProduct.isAvailable}");
}