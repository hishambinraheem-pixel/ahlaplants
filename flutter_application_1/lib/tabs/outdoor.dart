import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/outdoorcustm.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:flutter_application_1/viewlist/outdoorproductpage.dart';

class Outdoor extends StatefulWidget {
  const Outdoor({super.key});

  @override
  State<Outdoor> createState() => _OutdoorState();
}

class _OutdoorState extends State<Outdoor> {
  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 0.6,
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      children: [
        Outdoorcustm(
          image1: "assets/aglamenia outdoor.jpeg",
          name1: "Aglamenia",
          price1: "Outdoor",
          last: "₹1500",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/alganemia.png',
                    name: 'Aglamenia',
                    price: '₹1500',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/WhatsApp Image 2026-01-22 at 14.04.36 (2).jpeg",
          name1: "Jade Mini Plant",
          price1: "Outdoor",
          last: "₹1500",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/jadminipng.png',
                    name: 'Jade Mini Plant',
                    price: '₹1500',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/peace lily outdoor.jpeg",
          name1: "Peace Lily",
          price1: "Outdoor",
          last: "₹2500",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/peaceliliiipng.png',
                    name: 'Peace Lily',
                    price: '₹2500',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/WhatsApp Image 2026-02-02 at 16.23.42.jpeg",
          name1: "Paradise Plant",
          price1: "Outdoor",
          last: "₹500",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/paradise.png',
                    name: 'Paradise Plant',
                    price: '₹500',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/WhatsApp Image 2026-01-22 at 14.04.36 (3).jpeg",
          name1: "Strelizia",
          price1: "Outdoor",
          last: "₹2500",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/strezilla.png',
                    name: 'Strelizia',
                    price: '₹2500',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/WhatsApp Image 2026-01-22 at 14.04.37 (1).jpeg",
          name1: "Money Gold",
          price1: "Outdoor",
          last: "₹1800",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/money_plant.png',
                    name: 'Money Gold',
                    price: '₹1800',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/WhatsApp Image 2026-02-03 at 16.44.04.jpeg",
          name1: "Bamboo Plant",
          price1: "Outdoor",
          last: "₹1200",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/bamboo png.jpeg',
                    name: 'Bamboo Plant',
                    price: '₹1200',
                  ),
                ),
              ),
            );
          },
        ),
        Outdoorcustm(
          image1: "assets/WhatsApp Image 2026-02-03 at 16.44.05.jpeg",
          name1: "Snake Plant",
          price1: "Outdoor",
          last: "₹299",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Outdoorproductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/snake png.jpeg',
                    name: 'Snake Plant',
                    price: '₹299',
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
