import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/entrance.dart';

class Splashahla extends StatefulWidget {
  const Splashahla({super.key});

  @override
  State<Splashahla> createState() => _SplashahlaState();
}

class _SplashahlaState extends State<Splashahla> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Entrance()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: Color(0xFF4E6E52)),
        child: Center(child: Image.asset("assets/ahla_logo_white.png.png")),
      ),
    );
  }
}
