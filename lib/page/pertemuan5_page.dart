import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/list_page.dart';
import 'package:flutter_application_1/page/profile_page.dart';

class PertemuanPage extends StatelessWidget {
  const PertemuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pertemuan 5"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ListPage(),
                  ),
                );
              },
              child: Text("Ke ListView"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(),
                  ),
                );
              },
              child: Text("Ke Profile"),
            ),

          ],
        ),
      ),
    );
  }
}