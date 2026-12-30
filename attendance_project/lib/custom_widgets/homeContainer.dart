import 'package:flutter/material.dart';

class CustamContainer extends StatelessWidget {
  Color? color;
  Widget? child;
  CustamContainer({super.key, this.color, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 81,
      width: 170,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 0,
            blurRadius: 0,
            offset: Offset(0, 1), // Shadow offset
          ),
        ],
      ),
      child: child,
    );
  }
}
