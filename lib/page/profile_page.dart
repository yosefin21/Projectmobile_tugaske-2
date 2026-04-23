import 'package:flutter/material.dart';
import 'package:flutter_application_1/page/beranda_page.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String summary = "";
  String experience = "";
  String year = "";

  final TextEditingController summaryController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  List<Widget> page = [BerandaPage(), ProfilePage()];
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/bg.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: Container(
                    alignment: Alignment(0.0, 2.5),
                    child: CircleAvatar(
                      backgroundImage: AssetImage("assets/images/profil.jpg"),
                      radius: 60.0,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 60),

              Text(
                "Yosefin Nita Bu'ulolo",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.blueGrey,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w400,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Sumatera Utara, Indonesia",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black45,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w300,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Flutter Software Engineer",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black45,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w300,
                ),
              ),

              SizedBox(height: 10),

              Card(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Text(
                        "Project",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text("16"),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              Card(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [

                      Column(
                        children: [
                          Text(
                            "1.2K",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("Followers"),
                        ],
                      ),

                      Column(
                        children: [
                          Text(
                            "500",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("Following"),
                        ],
                      ),

                      Column(
                        children: [
                          Text(
                            "3.5K",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("Like"),
                        ],
                      ),

                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [

                    TextField(
                      controller: summaryController,
                      decoration: InputDecoration(
                        labelText: "Summary",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 10),

                    TextField(
                      controller: experienceController,
                      decoration: InputDecoration(
                        labelText: "Experience",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 10),

                    TextField(
                      controller: yearController,
                      decoration: InputDecoration(
                        labelText: "Tahun (2018-2025)",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          summary = summaryController.text;
                          experience = experienceController.text;
                          year = yearController.text;
                        });
                      },
                      child: Text("Simpan"),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Card(
                margin: EdgeInsets.all(20),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Summary :",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(summary),

                      SizedBox(height: 10),

                      Text(
                        "Experience :",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(experience),

                      SizedBox(height: 10),

                      Text(
                        year,
                        style: TextStyle(color: Colors.grey),
                      ),

                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}