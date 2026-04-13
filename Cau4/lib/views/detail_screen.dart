import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../utils/mock_data.dart';

class DetailScreen extends StatelessWidget {
  final Product product; // Dữ liệu được truyền qua đây

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('Giá: \$${product.price}', style: const TextStyle(fontSize: 20, color: Colors.green)),
            const SizedBox(height: 20),
            const Text('Mô tả:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(product.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 25),
            Text(
              MockData.mssv,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            )
          ],
        ),
      ),
    );
  }
}