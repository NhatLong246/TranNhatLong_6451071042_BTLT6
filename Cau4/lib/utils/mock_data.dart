import '../models/product_model.dart';

class MockData {
  static List<Product> products = [
    Product(name: 'iPhone 15', price: 999.0, description: 'Điện thoại Apple mới nhất'),
    Product(name: 'MacBook M3', price: 1299.0, description: 'Laptop mạnh mẽ cho công việc'),
    Product(name: 'AirPods Pro', price: 249.0, description: 'Tai nghe chống ồn đỉnh cao'),
    Product(name: 'iPad Pro', price: 799.0, description: 'Máy tính bảng cho đồ họa'),
  ];
  static const String mssv = 'MSSV: 6451071042';
}