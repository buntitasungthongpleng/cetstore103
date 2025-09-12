import 'package:flutter/material.dart';
import 'screen/home.dart'; // สมมติคุณมีหน้า HomePage

void main() {
  runApp(const Cet103Store());
}

class Cet103Store extends StatelessWidget {
  const Cet103Store({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CET STORE 103',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // พื้นหลังทั้งแอพ
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 250, 171, 91), // ส้มโทนอ่อน
          foregroundColor: const Color.fromARGB(255, 0, 0, 0),       // ตัวอักษรสีดำ
          titleTextStyle: const TextStyle(
            fontWeight: FontWeight.bold,       // ตัวหนา
            fontSize: 20,
          ),
        ),
      ),
      home: const HomePage(), // หน้าแรก
    );
  }
}
