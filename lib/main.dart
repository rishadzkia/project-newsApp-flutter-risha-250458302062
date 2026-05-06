import 'package:flutter/material.dart';
import 'package:news_appgetx/page/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // Warna tema aplikasi
  static const Color green = Color(0xFF86A788);
  static const Color beige = Color(0xFFFFFDEC);

  @override

  
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      home: SplashScreenPage(),
    );
  }
}
