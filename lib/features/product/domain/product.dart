class Product {
  final String id;
  final String name;
  final int stock;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.stock,
    required this.price,
  });

  // untuk simpan ke local storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'stock': stock,
    'price': price,
  };

  // untuk ambil dari local storage
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      stock: json['stock'],
      price: (json['price'] as num).toDouble(),
    );
  }
}
