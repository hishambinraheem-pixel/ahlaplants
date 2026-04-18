import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/allcustm.dart';
import 'package:flutter_application_1/items/allist.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:flutter_application_1/pages/buy.dart';

import 'package:flutter_application_1/viewlist/productpage.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Allpage extends StatefulWidget {
  const Allpage({super.key});

  @override
  State<Allpage> createState() => _AllpageState();
}

class _AllpageState extends State<Allpage> {
  final data = Hive.box<Saveproduct>('my_box');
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
        Allcustm(
          image: "assets/ChatGPT Image Feb 2, 2026, 10_56_42 AM.png",
          title: "Combos",
          price: "Get 4 at ₹600",
        ),
        Allcustm(
          image: "assets/ChatGPT Image Feb 2, 2026, 12_48_56 PM.png",
          title: "Plant Care",
          price: "Upto 65%off",
        ),
        Allist(
          image1: "assets/WhatsApp Image 2026-01-22 at 14.04.36 (2).jpeg",
          name1: "Jade Mini Plant ",
          price1: "Outdoor",
          price2: "From₹1299",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Productpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/ChatGPT Image Jan 23, 2026, 03_35_03 PM.png",
                    name: "Jade Mini Plant",
                    price: "From₹1299",
                  ),
                ),
              ),
            );
          },
        ),
        Allist(
          image1: "assets/WhatsApp Image 2026-01-22 at 14.04.36 (3).jpeg",
          name1: "Strelizia",
          price1: "Outdoor",
          price2: "From₹1569",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Productpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/ChatGPT Image Jan 23, 2026, 03_30_02 PM.png',
                    name: 'Strelizia',
                    price: 'From₹1569',
                  ),
                ),
              ),
            );
          },
        ),
        Allist(
          image1: "assets/rubberplantindoor.jpeg",
          name1: "RubbePlant  ",
          price1: "Indoor",
          price2: "From₹1399",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Productpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/rubberplant.png.png',
                    name: 'RubbePlant ',
                    price: 'From₹1399',
                  ),
                ),
              ),
            );
            Buy(
              image: "assets/money_plant.png",
              name: "RubbePlants",
              price: "From₹1399",
            );
          },
        ),
        Allist(
          image1: "assets/ficuus bonsai plant.jpeg",
          name1: "Ficus Bonsai",
          price1: "Indoor",
          price2: "From₹1799",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Productpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: 'assets/ficusbonsaipng.png',
                    name: 'Ficus Bonsai',
                    price: 'From₹1799',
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
