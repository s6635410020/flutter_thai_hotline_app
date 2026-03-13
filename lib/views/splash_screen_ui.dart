import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import 'home_ui.dart';

class SplashScreenUI extends StatefulWidget {
  const SplashScreenUI({super.key});

  @override
  State<SplashScreenUI> createState() => _SplashScreenUIState();
}

class _SplashScreenUIState extends State<SplashScreenUI> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeUI()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD3F3F2),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Color.fromARGB(255, 255, 255, 255),
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Icon(
                Icons.support_agent_rounded,
                size: 90,
                color: Color.fromARGB(255, 44, 67, 141),
              ),
            ),
            SizedBox(height: 35),
            Text(
              'THAI HOTLINE',
              style: GoogleFonts.kanit(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 44, 67, 141),
                letterSpacing: 1.5,
              ),
            ),
            Text(
              'สายด่วนไทย',
              style: GoogleFonts.kanit(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: Color.fromARGB(255, 64, 78, 157),
              ),
            ),
            SizedBox(height: 60),
            CircularProgressIndicator(
              color: Color.fromARGB(255, 255, 255, 255),
              strokeWidth: 4,
            ),
          ],
        ),
      ),
    );
  }
}
