import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/pertemuan6_page.dart';
import 'package:flutter_application_1/page/profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget buildMenu(String title, IconData icon, Color color, Widget page) {
    return GestureDetector(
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
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.2), // FIX Flutter baru
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withValues(alpha: 0.15), // FIX
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // DASHBOARD GRID
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            buildMenu(
              "Pertemuan 5",
              Icons.menu_book,
              Colors.blue,
              const Scaffold(
                body: Center(child: Text("Halaman Pertemuan 5")),
              ),
            ),
            buildMenu(
              "Pertemuan 6",
              Icons.menu_book,
              Colors.green,
              Pertemuan6Page(),
            ),
            buildMenu(
              "Pertemuan 7",
              Icons.menu_book,
              Colors.orange,
              const Scaffold(
                body: Center(child: Text("Halaman Pertemuan 7")),
              ),
            ),
            buildMenu(
              "Pertemuan 8",
              Icons.menu_book,
              Colors.purple,
              const Scaffold(
                body: Center(child: Text("Halaman Pertemuan 8")),
              ),
            ),
          ],
        ),
      ),

      // PROFILE (kode dosen)
      const ProfilePage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // AppBar berubah sesuai halaman
      appBar: _selectedIndex == 0
          ? AppBar(
              title: const Text("Dashboard"),
              centerTitle: true,
              backgroundColor: Colors.blue,
              elevation: 0,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              ),
            )
          : null,

      body: pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}