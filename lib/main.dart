import 'package:flutter/material.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(const BlasterApp());
}

class BlasterApp extends StatelessWidget {
  const BlasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
