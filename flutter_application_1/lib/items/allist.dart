import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Allist extends StatefulWidget {
  final String image1;
  final String name1;
  final String price1;
  final String price2;
  final IconData? deletebutton;
  final VoidCallback onpressed;

  const Allist({
    super.key,
    required this.image1,
    required this.name1,
    required this.price1,
    required this.price2,
    required this.onpressed,
    this.deletebutton,
  });

  @override
  State<Allist> createState() => _AllistState();
}

class _AllistState extends State<Allist> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onpressed,
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: AssetImage(widget.image1),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              widget.name1,
              style: GoogleFonts.aBeeZee(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.price1,
              style: GoogleFonts.cabin(
                fontSize: 10,
                color: const Color.fromARGB(255, 31, 100, 33),
              ),
            ),
            Row(
              children: [
                Text(widget.price2, style: GoogleFonts.cabin(fontSize: 15)),
                Icon(widget.deletebutton),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
