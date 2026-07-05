import 'package:flutter/material.dart';
import 'main_navigation.dart';

void main() {
  runApp(const YourDeadlineApp());
}

class YourDeadlineApp extends StatelessWidget {
  const YourDeadlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YourDeadline',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Latar belakang broken white khas desain
        scaffoldBackgroundColor: const Color(0xFFF9F9F6),
        primaryColor: const Color(0xFF1B3322), // Deep Sage Green untuk Button/Header
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B3322),
          primary: const Color(0xFF1B3322),
          secondary: const Color(0xFFC8E6C9), // Light Sage untuk aktif menu
        ),
        fontFamily: 'PlusJakartaSans', // Sesuaikan jika menggunakan font khusus
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}