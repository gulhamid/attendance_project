import 'package:attendance_project/Component/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
import 'package:google_fonts/google_fonts.dart';



class CustomProfileBottom extends StatelessWidget {
  String text;
  FontWeight? fontWeight;
  final String svgIcon;
  final bool isLastButton;
  void Function()? onTap;

  CustomProfileBottom({
    required this.text,
    required this.svgIcon,
    this.isLastButton = false,
    required this.mediaquerry,
    required this.onTap,
    this.fontWeight,
  });

  final Size mediaquerry;

  @override
  Widget build(BuildContext context) {
    Color textColor = isLastButton ? Colors.red : blackColor;
    Color iconColor = isLastButton ? Colors.red : blueColor;

    return Container(
      height: mediaquerry.height * 0.1,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffFFFFFF),
        boxShadow: [
          BoxShadow(
            color: Color(0xff3333331A).withOpacity(0.1),
            offset: Offset(0, 4),
            blurRadius: 24,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: SvgIcon(icon: SvgIconData(svgIcon.toString()), color: iconColor),
          ),
          SizedBox(width: 15),
          Text(
            text.toString(),
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                color: textColor,
              ),
            ),
          ),
          Spacer(),
          InkWell(
            onTap: onTap,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              height: mediaquerry.height * 0.06,
              width: mediaquerry.width * 0.13,
              decoration: BoxDecoration(
                color:  Color(0xffFFFFFF),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isLastButton ? Color(0xffFF6B6B) : Color(0xff3498D8),
                ),
              ),
              child: Icon(Icons.arrow_forward_ios_rounded, size: 15, color: isLastButton ? Color(0xffFF6B6B) : blackColor),
            ),
          )
        ],
      ),
    );
  }
}
