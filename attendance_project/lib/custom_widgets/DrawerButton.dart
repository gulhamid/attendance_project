import 'package:attendance_project/Component/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DrawerButtons extends StatelessWidget {
  String? text;
  IconData? icon2;
  final bool isLastButton;
  void Function()? onTap;
   DrawerButtons({required this.text,required this.icon2,this.isLastButton=false,this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
          margin: EdgeInsets.symmetric(horizontal: 14),
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  color: Color(0xff3333331A).withOpacity(0.1),
                  blurRadius: 24,
                  offset: Offset(0, 4)
              )
            ]
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
             Text(text.toString(),style: GoogleFonts.poppins(textStyle:TextStyle(color: isLastButton ? Colors.red : blackColor,)),),
              Spacer(),
              Icon(icon2,color:isLastButton ? Colors.red : blackColor,)
            ],
          ),
        ),
      ),
    );
  }
}