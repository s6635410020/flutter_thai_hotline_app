import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const ThaiHotlineApp());
}

class ThaiHotlineApp extends StatelessWidget {
  const ThaiHotlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'สายด่วน THAILAND',

      //ธีมหลักของแอปพลิเคชัน
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),

        useMaterial3: true,
        // กำหนดสีหลักของแอป
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0288D1)),
      ),

      // สั่งให้ไปหน้าแรกสุดที่แอปเปิด
      home: SplashScreenUI(),
    );
  }
}
