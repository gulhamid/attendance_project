import 'package:attendance_project/Component/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Custom_Mesgs extends StatelessWidget {
  String text;
   Custom_Mesgs({
    super.key,
    required this.mediaquerry,
     required this.text
  });

  final Size mediaquerry;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          margin: EdgeInsets.only(right: 10,top: 12),
          height: 30,
          width: 142,
          decoration: BoxDecoration(
              color: blueColor,
              borderRadius: BorderRadius.circular(12)
          ),
          child: Center(child: Text(text.toString(),style: GoogleFonts.poppins(textStyle:TextStyle(color: WhiteColor,fontSize: 15)),)),
        ),
      ],
    );
  }
}