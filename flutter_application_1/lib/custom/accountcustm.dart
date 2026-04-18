import 'package:flutter/material.dart';

class Accountcustm extends StatefulWidget {
  final String title;
  final IconData? deleticon;

  final VoidCallback onTap;

  const Accountcustm({
    super.key,
    required this.title,
    required this.deleticon,
    required this.onTap,
  });

  @override
  State<Accountcustm> createState() => _AccountcustmState();
}

class _AccountcustmState extends State<Accountcustm> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: widget.onTap,
        child: Container(
          height: 55,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 22, 43, 23),
                Color.fromARGB(255, 37, 61, 49),
              ],
            ),
            borderRadius: BorderRadius.circular(14),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  textAlign: TextAlign.center,
                  widget.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                onPressed: widget.onTap,
                icon: Icon(widget.deleticon, color: Colors.white, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
