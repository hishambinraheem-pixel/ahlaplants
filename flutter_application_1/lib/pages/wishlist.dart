import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/Wishlistcustom.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Wishlist extends StatefulWidget {
  const Wishlist({super.key});

  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  late Box<WishlistProduct> wish;
  int? currentUid;

  @override
  void initState() {
    super.initState();

    wish = Hive.box<WishlistProduct>('wish_box');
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
      appBar: AppBar(title: Text("Wishlist"), automaticallyImplyLeading: false),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFF6FAF8E)],
          ),
        ),
        child: ValueListenableBuilder<Box<WishlistProduct>>(
          valueListenable: wish.listenable(),
          builder: (context, box, _) {
            if (currentUid == null) {
              return Center(child: CircularProgressIndicator());
            }

            final userWishlist = box.values
                .where((item) => item.uid == currentUid)
                .toList();
            if (userWishlist.isEmpty) {
              return Center(child: Text("Wishlist is empty"));
            }

            return GridView.builder(
              padding: EdgeInsets.all(12),
              itemCount: userWishlist.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.6,
              ),
              itemBuilder: (context, index) {
                final product = userWishlist[index];

                return Wishlistcustom(
                  image: product.image,
                  text1: product.name,
                  text2: product.price,
                  deleticon: Icons.delete,

                  onpressed: () {},
                );
              },
            );
          },
        ),
      ),
    );
  }
}
