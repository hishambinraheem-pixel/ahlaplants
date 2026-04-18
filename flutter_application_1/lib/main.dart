import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/model.dart';

import 'package:flutter_application_1/splashahla.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(SaveproductAdapter());
  await Hive.openBox<Saveproduct>('my_box');
  Hive.registerAdapter(WishlistProductAdapter());
  await Hive.openBox<WishlistProduct>('wish_box');
  await Hive.openBox<Cartitems>("cart_box");
  Hive.registerAdapter(CartitemsAdapter());
  await Hive.openBox<Person>("personBox");
  Hive.registerAdapter(PersonAdapter());
  await Hive.openBox<Adminside>("my_orders");
  Hive.registerAdapter(AdminsideAdapter());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Splashahla(), debugShowCheckedModeBanner: false);
  }
}
