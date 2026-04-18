import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/ordercstm.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  late Box<Adminside> orderbox;
  int? currentUid;
  @override
  void initState() {
    super.initState();
    orderbox = Hive.box<Adminside>('my_orders');
    loadUid();
  }

  void loadUid() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      currentUid = prefs.getInt('currentUid');
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Orders"), backgroundColor: Colors.green),
      body: ValueListenableBuilder(
        valueListenable: orderbox.listenable(),

        builder: (context, Box<Adminside> box, _) {
          if (box.isEmpty) {
            return Center(child: Text("No Orders Yet"));
          }
          final userOrders = box.values
              .where((item) => item.uid == currentUid)
              .toList();

          return ListView.builder(
            itemCount: userOrders.length,
            itemBuilder: (context, index) {
              final order = userOrders[index];

              return Ordercstm(
                image: order.image,
                name: order.name,
                name2: "Expected delivery: 19 Feb",
                price: order.price,
              );
            },
          );
        },
      ),
    );
  }
}
