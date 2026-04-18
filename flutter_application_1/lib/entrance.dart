import 'package:flutter/material.dart';
import 'package:flutter_application_1/login.dart';

class Entrance extends StatefulWidget {
  const Entrance({super.key});

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,

            image: AssetImage("assets/enterance.jpg"),
          ),
        ),

        padding: EdgeInsets.symmetric(horizontal: 23),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            Image.asset("assets/ahla_logo_white.png.png"),

            Text(
              "Discover a World of beautiful plants,handpicked for your home and garden.Whether you're a seasoned plant parent or just startng your green journey,we have the perfect plants for you",
              style: TextStyle(
                fontSize: 20,
                height: 1.4,
                color: Colors.white,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.only(left: 180),

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4E6E52),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (context) => Login()),
                  );
                },

                child: Text("Get Started", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
