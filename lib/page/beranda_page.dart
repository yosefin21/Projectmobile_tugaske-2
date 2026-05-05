import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/pertemuan5_page.dart';
import 'package:flutter_application_1/page/pertemuan6_page.dart';
import 'package:flutter_application_1/page/pertemuan7_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({Key? key}) : super(key: key);

  // WIDGET MENU
  Widget buildMenu(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 8,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Beranda"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            buildMenu(
              context,
              "Pertemuan 5",
              Icons.menu_book,
              Colors.blue,
              const PertemuanPage(),
            ),

            buildMenu(
              context,
              "Pertemuan 6",
              Icons.menu_book,
              Colors.green,
              const Pertemuan6Page(),
            ),

            buildMenu(
              context,
              "Pertemuan 7",
              Icons.menu_book,
              Colors.orange,
              const RadiobuttonPage(),
            ),

            buildMenu(
              context,
              "Pertemuan 8",
              Icons.menu_book,
              Colors.purple,
              const Placeholder(),
            ),
          ],
        ),
      ),
    );
  }
}