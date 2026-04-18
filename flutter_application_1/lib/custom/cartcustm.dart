import 'package:flutter/material.dart';

class Cartcustm extends StatefulWidget {
  final String image;
  final String name;
  final String price;
  final int quantity;
  final VoidCallback onDelete;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  const Cartcustm({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onDelete,
  });

  @override
  State<Cartcustm> createState() => _CartmodelState();
}

class _CartmodelState extends State<Cartcustm> {
  int qty = 1;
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

          leading: Image.asset(
            widget.image,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
          title: Text(
            widget.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),

          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("100%Quality"),
              SizedBox(height: 4),
              Text(
                widget.price,
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.lightGreenAccent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () {
                            if (qty > 1) {
                              setState(() => qty--);
                            }
                          },
                          child: Icon(Icons.remove, size: 18),
                        ),
                        Padding(
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 6),
                          child: Text(qty.toString()),
                        ),

                        InkWell(
                          onTap: () {
                            setState(() => qty++);
                          },
                          child: Icon(Icons.add, size: 18),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          trailing: Column(
            children: [
              IconButton(
                padding: EdgeInsets.only(bottom: 10),
                icon: Icon(Icons.delete, color: Colors.grey),
                onPressed: widget.onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
