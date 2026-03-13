import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_ui.dart';

class SubAHomeUI extends StatefulWidget {
  const SubAHomeUI({super.key});

  @override
  State<SubAHomeUI> createState() => _SubAHomeUIState();
}

class _SubAHomeUIState extends State<SubAHomeUI> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('ไม่สามารถโทรออกได้ในขณะนี้')));
    }
  }

  Widget _buildHotlineCard(String title, String phone) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: Color(0xFF4DB6AC).withValues(alpha: 0.5), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              spreadRadius: 1,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xFFE3F2FD), width: 2),
            ),
            child: Padding(
              padding: EdgeInsets.all(4.0),
              child: Image.asset(
                'assets/images/$phone.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.image, color: Colors.grey),
              ),
            ),
          ),
          title: Text(
            title,
            style: GoogleFonts.kanit(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF0288D1)),
          ),
          subtitle: Text(
            phone,
            style: GoogleFonts.kanit(
                color: Color.fromARGB(255, 44, 67, 141),
                fontSize: 15,
                fontWeight: FontWeight.w600),
          ),
          trailing: Container(
            decoration:
                BoxDecoration(color: Color(0xFFE3F2FD), shape: BoxShape.circle),
            child: IconButton(
              icon: Icon(Icons.phone_in_talk, color: Color(0xFF0288D1)),
              onPressed: () => _makePhoneCall(phone),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 222, 244, 255),
        elevation: 1.0,
        automaticallyImplyLeading: false,
        title: Text(
          'สายด่วน THAILAND',
          style: GoogleFonts.kanit(
              color: Color.fromARGB(255, 13, 89, 112),
              fontWeight: FontWeight.bold,
              fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline, color: Color(0xFF0288D1)),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (context) => AboutUI())),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          Text(
            'การเดินทาง',
            textAlign: TextAlign.center,
            style: GoogleFonts.kanit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 44, 67, 141)),
          ),
          SizedBox(height: 15),
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                    color: Color.fromARGB(255, 78, 170, 204), width: 4),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5)),
                ],
              ),
              child: Icon(
                Icons.directions_car_rounded,
                size: 60,
                color: Color.fromARGB(255, 44, 67, 141),
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView(
              physics: BouncingScrollPhysics(),
              children: [
                _buildHotlineCard('กรมทางหลวงชนบท', '1146'),
                _buildHotlineCard('ตำรวจท่องเที่ยว', '1155'),
                _buildHotlineCard('ตำรวจทางหลวง', '1193'),
                _buildHotlineCard('ข้อมูลจราจร', '1197'),
                _buildHotlineCard('ขสมก.', '1348'),
                _buildHotlineCard('บขส.', '1490'),
                _buildHotlineCard('เส้นทางบนทางด่วน', '1543'),
                _buildHotlineCard('กรมทางหลวง', '1586'),
                _buildHotlineCard('การรถไฟแห่งประเทศไทย', '1690'),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
