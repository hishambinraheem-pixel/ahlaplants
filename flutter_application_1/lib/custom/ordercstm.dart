import 'package:flutter/material.dart';

class Ordercstm extends StatefulWidget {
  final String image;
  final String name;
  final String name2;
  final String price;

  const Ordercstm({
    required this.image,
    required this.name,
    required this.name2,
    required this.price,
    super.key,
  });

  @override
  State<Ordercstm> createState() => _OrdercstmState();
}

class _OrdercstmState extends State<Ordercstm> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color.fromARGB(31, 0, 0, 0),
            blurRadius: 30,
            blurStyle: BlurStyle.outer,
          ),
        ],
      ),
      child: Material(
        borderRadius: BorderRadius.circular(20),
        child: ListTile(
          contentPadding: EdgeInsets.all(10),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          title: Text(
            widget.name,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
          ),

          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("100%Quality"),
              SizedBox(height: 4),
              Text("Not Refunduable"),
              Text(
                widget.name2,
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
