import 'package:flutter/material.dart';
import '../utils/mock_data.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách sản phẩm')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: MockData.products.length,
              itemBuilder: (context, index) {
                final product = MockData.products[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    // Điều hướng và truyền object sang constructor
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Text(
            MockData.mssv,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          )
        ],
      )
    );
  }
}