class Product {
  final String name;
  final double price;

  Product({required this.name, required this.price});
}

final List<Product> mockProducts = [
  Product(name: 'iPhone 15 Pro', price: 999.0),
  Product(name: 'MacBook Air M3', price: 1299.0),
  Product(name: 'iPad Pro', price: 799.0),
  Product(name: 'Apple Watch Ultra', price: 799.0),
];
