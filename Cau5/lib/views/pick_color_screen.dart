import 'package:flutter/material.dart';
import '../utils/color_data.dart';
import '../widgets/color_item.dart';

class PickColorScreen extends StatelessWidget {
  const PickColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chọn một màu')),
      body: ListView.builder(
        itemCount: ColorData.colors.length,
        itemBuilder: (context, index) {
          final color = ColorData.colors[index];
          return ColorItem(
            color: color,
            onTap: () {
              // Đóng màn hình hiện tại và truyền biến 'color' về
              Navigator.pop(context, color);
            },
          );
        },
      ),
    );
  }
}