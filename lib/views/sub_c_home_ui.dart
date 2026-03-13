import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'about_ui.dart';

class SubCHomeUI extends StatefulWidget {
  const SubCHomeUI({super.key});

  @override
  State<SubCHomeUI> createState() => _SubCHomeUIState();
}

class _SubCHomeUIState extends State<SubCHomeUI> {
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

  Widget _buildHotlineCard(String title, String phone,
      {String? imageFile, String? displayPhone}) {
    String imageName = imageFile ?? phone;
    String showPhone = displayPhone ?? phone;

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
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xFFE3F2FD), width: 2),
            ),
            // ใช้ ClipRRect เพื่อตัดขอบรูปภาพให้โค้งมนรับกับกรอบพอดี
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/images/$imageName.png',
                fit: BoxFit.cover, // ซูมรูปให้เต็มกล่อง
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
            showPhone,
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
            'ธนาคาร',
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
                Icons.account_balance_rounded,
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
                _buildHotlineCard('ธนาคารกรุงเทพ', '1333'),
                _buildHotlineCard('ธนาคารออมสิน', '1115'),
                _buildHotlineCard('ธนาคารกสิกรไทย', '028888888',
                    displayPhone: '02 888 8888'),
                _buildHotlineCard('ธนาคารกรุงไทย', '021111111',
                    displayPhone: '02 111 1111'),
                _buildHotlineCard('ธนาคารกรุงศรี', '1572'),
                _buildHotlineCard('ทีเอ็มบีธนชาต (ttb)', '1428'),
                _buildHotlineCard('citibank', '1588'),
                _buildHotlineCard('LH BANK', '1327'),
                _buildHotlineCard('ธอส. (GH BANK)', '026459000',
                    displayPhone: '02 645 9000'),
                _buildHotlineCard('ไทยพาณิชย์ (SCB)', '027777777',
                    displayPhone: '02 777 7777'),
                _buildHotlineCard('KIATNAKIN PHATRA', '021655555',
                    displayPhone: '02 165 5555'),
                _buildHotlineCard('ธนาคารไทยเครดิต', '026975454',
                    displayPhone: '02 697 5454'),
                _buildHotlineCard('UOB', '022851555',
                    displayPhone: '02 285 1555'),
                _buildHotlineCard('TISCO', '026336000',
                    displayPhone: '02 633 6000'),
                _buildHotlineCard('ธนาคารอิสลาม', '022042766',
                    displayPhone: '02 204 2766'),
                _buildHotlineCard('CIMB THAI', '026267777',
                    displayPhone: '02 626 7777'),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
