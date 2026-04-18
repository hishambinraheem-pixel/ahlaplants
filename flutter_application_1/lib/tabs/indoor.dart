import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/indrcustm.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:flutter_application_1/viewlist/indoorproductpage.dart';
import 'package:hive_flutter/adapters.dart';

class Indoor extends StatefulWidget {
  const Indoor({super.key});

  @override
  State<Indoor> createState() => _IndoorState();
}

class _IndoorState extends State<Indoor> {
  final data = Hive.box<Saveproduct>("my_box");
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
        Indrcustm(
          image1: "assets/Luckywheelindoor.jpeg",

          name1: "Lucky Wheel",
          names: "₹1299",
          price1: "Indoor",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/luckywheel.png",
                    name: "Lucky Wheel",
                    price: "₹1299",
                  ),
                ),
              ),
            );
          },
        ),

        Indrcustm(
          image1: "assets/Luckybamboo indoor.jpeg",
          name1: "Lucky Bamboo",
          names: "₹6890",
          price1: "Indoor",

          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/lluckybamboo.png",
                    name: "Lucky Bamboo",
                    price: "₹6890",
                  ),
                ),
              ),
            );
          },
        ),
        Indrcustm(
          image1: "assets/rubberplantindoor.jpeg",
          name1: "Rubber Plant",
          names: "₹2299",
          price1: "Indoor",

          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/rubberplant.png.png",
                    name: "Rubber Plant",
                    price: "₹2299",
                  ),
                ),
              ),
            );
          },
        ),
        Indrcustm(
          image1: "assets/peacelily indoor.jpeg",
          name1: "Peace Lily",
          names: "₹1299",
          price1: "Indoor",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/peaceliliiipng.png",
                    name: "Peace Lily",
                    price: "₹1299",
                  ),
                ),
              ),
            );
          },
        ),
        Indrcustm(
          image1: "assets/ficuus bonsai plant.jpeg",
          name1: "Ficus Bonsai",
          names: "₹2299",
          price1: "Indoor",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/ficusbonsaipng.png",
                    name: "Ficus Bonsai",
                    price: "₹2299",
                  ),
                ),
              ),
            );
          },
        ),
        Indrcustm(
          image1: "assets/indoor.jpeg",
          name1: "Red Plant",
          names: "₹599",
          price1: "Indoor",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/redplant.png",
                    name: " Red Plant",
                    price: "₹599",
                  ),
                ),
              ),
            );
          },
        ),
        Indrcustm(
          image1: "assets/betal leaaf indoor.jpeg",
          name1: "Betal Leaf",
          names: "₹1690",
          price1: "Indoor",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/betalleaf.png",
                    name: "Betal Leaf",
                    price: "₹1690",
                  ),
                ),
              ),
            );
          },
        ),
        Indrcustm(
          image1: "assets/moneyplantindoor.jpeg",
          name1: "Money hangig",
          names: "₹1890",
          price1: "Indoor",
          onpressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => IndoorProductpage(
                  widget: Saveproduct(
                    uid: 0,
                    image: "assets/hanging.png",
                    name: "Money hangig",
                    price: "1890",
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
