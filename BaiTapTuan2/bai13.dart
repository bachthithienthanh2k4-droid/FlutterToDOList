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

  // Map -> Product
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'].toDouble(),
      isAvailable: map['isAvailable'],
    );
  }

  // Product -> Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'isAvailable': isAvailable,
    };
  }
}

class Order {
  String orderId;
  List<Product> items;

  Order({
    required this.orderId,
    required this.items,
  });

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      orderId: map['order_id'],
      items: List<Product>.from(
        map['items'].map(
          (item) => Product.fromMap(item),
        ),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'order_id': orderId,
      'items': items.map((item) => item.toMap()).toList(),
    };
  }
}

void main() {
  Map<String, dynamic> jsonData = {
    "order_id": "DH_2026",
    "items": [
      {
        "id": "P01",
        "name": "Chuột không dây",
        "price": 350000,
        "isAvailable": true
      },
      {
        "id": "P02",
        "name": "Lót chuột cỡ lớn",
        "price": 120000,
        "isAvailable": true
      }
    ]
  };

  Order order = Order.fromMap(jsonData);

  print("Mã đơn hàng: ${order.orderId}");

  for (Product p in order.items) {
    print("${p.name} - ${p.price} VNĐ");
  }

  Map<String, dynamic> orderMap = order.toMap();

  print("\nDữ liệu Map:");
  print(orderMap);
}