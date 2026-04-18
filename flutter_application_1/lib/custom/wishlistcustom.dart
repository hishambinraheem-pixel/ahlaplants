import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Wishlistcustom extends StatefulWidget {
  final String image;
  final String text1;
  final String text2;
  final IconData? deleticon;
  final VoidCallback onpressed;

  const Wishlistcustom({
    super.key,
    required this.image,
    required this.text1,
    required this.text2,
    required this.deleticon,
    required this.onpressed,
  });

  @override
  State<Wishlistcustom> createState() => _WishlistcustomState();
}

class _WishlistcustomState extends State<Wishlistcustom> {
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
                  image: AssetImage(widget.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text(
              widget.text1,
              style: GoogleFonts.aBeeZee(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Text(
                  widget.text2,
                  style: GoogleFonts.cabin(
                    fontSize: 13,
                    color: const Color.fromARGB(255, 31, 100, 33),
                  ),
                ),
                IconButton(
                  onPressed: widget.onpressed,
                  icon: Icon(widget.deleticon),
                ),
              ],
            ),
            SizedBox(height: 1),
          ],
        ),
      ),
    );
  }
}
