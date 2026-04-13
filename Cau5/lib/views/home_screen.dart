import 'package:cau5/utils/color_data.dart';
import 'package:flutter/material.dart';
import 'pick_color_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Biến lưu trữ màu hiện tại (mặc định là xám)
  Color _selectedColor = Colors.grey;

  Future<void> _navigateAndPickColor() async {
    // Mở màn hình PickColorScreen và ĐỢI kết quả trả về
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PickColorScreen()),
    );

    // Kiểm tra xem kết quả có phải là một đối tượng Color không
    // (Đề phòng trường hợp user bấm nút Back vật lý chứ không chọn màu)
    if (result != null && result is Color) {
      setState(() {
        _selectedColor = result; // Cập nhật màu mới và vẽ lại UI
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang chủ')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Box hiển thị màu
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: _selectedColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black26, width: 2),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _navigateAndPickColor,
              child: const Text('Pick Color'),
            ),
            const SizedBox(height: 30),
            Text(
              ColorData.mssv,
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