import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUI extends StatefulWidget {
  const AboutUI({super.key});

  @override
  State<AboutUI> createState() => _AboutUIState();
}

class _AboutUIState extends State<AboutUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // ส่วนของแถบด้านบน (AppBar)
      appBar: AppBar(
        backgroundColor: Color(0xFFE0E0E0), // สีเทาอ่อนตามภาพต้นแบบ
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'สายด่วน THAILAND',
          style: GoogleFonts.kanit(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ผู้จัดทำ',
                style: GoogleFonts.kanit(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 25),

              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset('assets/images/img-2.png',
                    fit: BoxFit.contain),
              ),

              SizedBox(height: 15),

              Text(
                'มหาวิทยาลัยเอเชียอาคเนย์',
                style: GoogleFonts.kanit(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 30),

              // กล่องกลมใส่รูปโปรไฟล์นักศึกษา
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.5), width: 2),
                ),
                child: Center(
                  child: ClipOval(
                    child: Image.asset('assets/images/img-1.png',
                        width: 130, height: 130, fit: BoxFit.cover),
                  ),
                ),
              ),
              SizedBox(height: 25),

              // ข้อมูลนักศึกษา
              Text(
                'รหัสนักศึกษา : 6635410020',
                style: GoogleFonts.kanit(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 10),
              Text(
                'ชื่อ-สกุลนักศึกษา  : Phakkawadee Sarawan',
                style: GoogleFonts.kanit(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 10),
              Text(
                'อีเมล์นักศึกษา : s6635410020@sau.ac.th',
                style: GoogleFonts.kanit(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 10),
              Text(
                'ชื่อสาขาวิชา : สารสนเทศเพื่อธุรกิจดิจิทัล',
                style: GoogleFonts.kanit(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 10),
              Text(
                'ชื่อคณะ :  บริหารธุรกิจ',
                style: GoogleFonts.kanit(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
