import 'package:cau2/utils/constants.dart';
import 'package:flutter/material.dart';
import '../views/home_screen.dart';
import '../views/profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppConstants.home,
      routes: {
        AppConstants.home: (context) => const HomeScreen(),
        AppConstants.profile: (context) => const ProfileScreen(),
      },
    );
  }
}