import 'package:flutter/material.dart';
import 'package:flutter_application_1/tabs/all.dart';
import 'package:flutter_application_1/tabs/indoor.dart';
import 'package:flutter_application_1/tabs/outdoor.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.center,
              end: Alignment.bottomCenter,
              colors: [Colors.white, Color(0xFF6FAF8E)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30),

              Text("Estd2026", style: GoogleFonts.poppins(fontSize: 10)),
              Text("AHLA", style: GoogleFonts.cinzel(fontSize: 30)),
              Text(
                "Where Nature Breathes",
                style: GoogleFonts.montserrat(fontSize: 15),
              ),

              SizedBox(height: 10),

              Padding(
                padding: EdgeInsets.all(20),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: "Find your Plant",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),

              TabBar(
                labelColor: Colors.black,
                indicatorColor: Colors.green,
                tabs: [
                  Tab(text: 'All'),
                  Tab(text: 'Indoor'),
                  Tab(text: 'Outdoor'),
                ],
              ),

              Expanded(
                child: TabBarView(children: [Allpage(), Indoor(), Outdoor()]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
