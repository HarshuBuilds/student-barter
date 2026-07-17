import 'package:flutter/material.dart';
import 'screens/main_shell.dart';

void main() {
  runApp(const StudentBarterApp());
}

class StudentBarterApp extends StatelessWidget {
  const StudentBarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Barter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3F51B5), // Deep Indigo Primary
          primary: const Color(0xFF3F51B5),
          secondary: const Color(0xFFFFC107), // Vibrant Amber Accent
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Off-White Background
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}
