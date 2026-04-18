import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/payanime.dart';

import 'package:flutter_application_1/models/model.dart';

import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/service/function.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IndoorProductpage extends StatefulWidget {
  final Saveproduct widget;
  const IndoorProductpage({super.key, required this.widget});

  @override
  State<IndoorProductpage> createState() => _PlantDetailsState();
}

class _PlantDetailsState extends State<IndoorProductpage> {
  bool isFav = false;
  final data = Hive.box<WishlistProduct>('wish_box');
  final datas = Hive.box<Cartitems>('cart_box');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              int? uid = prefs.getInt('currentUid');
              if (uid == null) {
                return;
              }
              setState(() => isFav = !isFav);
              data.add(
                WishlistProduct(
                  uid: uid,
                  image: widget.widget.image,
                  name: widget.widget.name,
                  price: widget.widget.price,
                ),
              );

              datas.add(
                Cartitems(
                  uid: uid,
                  image: widget.widget.image,
                  name: widget.widget.name,
                  price: widget.widget.price,
                ),
              );
            },
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.green,
            ),
          ),
        ],
      ),

      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.72,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 22, 43, 23),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(300),
                  topRight: Radius.circular(300),
                ),
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Image.asset(widget.widget.image, height: 400),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.widget.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    widget.widget.price,
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 16),

                  Text(
                    "Indoor and outdoor plants add natural beauty and freshness "
                    "to homes, gardens, and workspaces.\n"
                    "They grow well in suitable light conditions and "
                    "adapt easily to different environments.\n"
                    "Plants help purify the air and create a calm, "
                    "healthy, and refreshing atmosphere.\n"
                    "Easy to maintain and naturally uplifting, they are "
                    "perfect for every plant lover.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightGreen,
                            padding: EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 28,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () async {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Payanime(),
                              ),
                            );
                            final prefs = await SharedPreferences.getInstance();
                            int? uid = prefs.getInt('currentUid');

                            if (uid == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Please Login First")),
                              );
                              return;
                            }
                            final orderBox = Hive.box<Adminside>('my_orders');
                            orderBox.add(
                              Adminside(
                                image: widget.widget.image,
                                name: widget.widget.name,
                                name2: widget.widget.price,
                                price: widget.widget.price,
                                uid: uid,
                              ),
                            );
                          },
                          child: Text(
                            "Buy Now",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            addProduct(
                              Saveproduct(
                                uid: 0,
                                image: widget.widget.image,
                                name: widget.widget.name,
                                price: widget.widget.price,
                              ),
                            );
                            final prefs = await SharedPreferences.getInstance();
                            int? uid = prefs.getInt('currentUid');
                            if (uid == null) {
                              return;
                            }

                            datas.add(
                              Cartitems(
                                uid: uid,
                                image: widget.widget.image,

                                name: widget.widget.name,

                                price: widget.widget.price,
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Added to Cart"),
                                duration: Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Cart()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightGreen,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 24,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            "Add to cart",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
