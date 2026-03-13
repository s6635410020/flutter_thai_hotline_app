import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ดึงหน้าย่อยทั้ง 4 หน้าเข้ามาทำงานร่วมกัน
import 'sub_a_home_ui.dart';
import 'sub_b_home_ui.dart';
import 'sub_c_home_ui.dart';
import 'sub_d_home_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  // ตัวแปรสำหรับเก็บว่าตอนนี้ผู้ใช้กำลังเลือกแท็บไหนอยู่ (เริ่มที่ 0 คือหน้าการเดินทาง)
  int _selectedIndex = 0;

  // ลิสต์รายการหน้าจอย่อยทั้ง 4 หน้า
  final List<Widget> _pages = [
    SubAHomeUI(),
    SubBHomeUI(), 
    SubCHomeUI(), 
    SubDHomeUI(), 
  ];

  // ฟังก์ชันนี้จะทำงานเมื่อมีการกดปุ่มที่เมนูด้านล่าง
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // เปลี่ยนค่า index เพื่อสลับหน้าจอ
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🌟 ส่วนสำคัญ: แสดงเนื้อหาหน้าจอตาม index ที่เลือกล่าสุด
      body: _pages[_selectedIndex],

      // ย้าย BottomNavigationBar จากหน้า Sub มาไว้ที่หน้า Home ควบคุมแบบเบ็ดเสร็จ
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex, // บอกว่าตอนนี้อยู่แท็บไหน
        onTap: _onItemTapped, // สั่งให้เรียกฟังก์ชันเมื่อมีการกดแท็บ
        selectedLabelStyle: GoogleFonts.kanit(fontSize: 10, fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.kanit(fontSize: 10),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car), 
            label: 'การเดินทาง',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital),
            label: 'อุบัติเหตุ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: 'ธนาคาร',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.power),
            label: 'สาธารณูปโภค',
          ),
        ],
      ),
    );
  }
}