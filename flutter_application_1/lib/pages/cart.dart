import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/cartcustm.dart';

import 'package:flutter_application_1/models/model.dart';
import 'package:flutter_application_1/pages/cartbuy.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  late Box<Cartitems> cartBox;
  int? currentUid;

  @override
  void initState() {
    super.initState();
    cartBox = Hive.box<Cartitems>('cart_box');
    loadUid();
  }

  void loadUid() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      currentUid = prefs.getInt('currentUid');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFF6FAF8E)],
          ),
        ),
        child: ValueListenableBuilder<Box<Cartitems>>(
          valueListenable: cartBox.listenable(),
          builder: (context, box, _) {
            if (currentUid == null) {
              return Center(child: CircularProgressIndicator());
            }
            final userCart = box.values
                .where((item) => item.uid == currentUid)
                .toList();

            if (userCart.isEmpty) {
              return Center(child: Text("Cart is empty"));
            }

            return ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: userCart.length,

              itemBuilder: (context, index) {
                final products = userCart[index];
                return Cartcustm(
                  image: products.image,
                  name: products.name,
                  price: products.price,
                  quantity: products.quantity,
                  onIncrease: () {
                    products.quantity++;
                    cartBox.putAt(
                      box.values.toList().indexOf(products),
                      products,
                    );
                  },
                  onDecrease: () {
                    products.quantity--;
                    cartBox.putAt(
                      box.values.toList().indexOf(products),
                      products,
                    );
                  },
                  onDelete: () {
                    cartBox.deleteAt(box.values.toList().indexOf(products));
                  },
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        color: Color(0xFF6FAF8E),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightGreen,
              padding: EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: () async {
              if (currentUid == null) return;

              final usersCart = cartBox.values
                  .where((item) => item.uid == currentUid)
                  .toList();

              if (usersCart.isEmpty) return;

              final orderBox = Hive.box<Adminside>('my_orders');

              for (var item in usersCart) {
                final order = Adminside(
                  image: item.image,
                  name: item.name,
                  name2: item.price,
                  price: item.price,
                  uid: item.uid,
                );
                await orderBox.add(order);
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Cartbuy(cartItems: usersCart),
                ),
              );
            },
            child: Text(
              "Order PLaced",
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
