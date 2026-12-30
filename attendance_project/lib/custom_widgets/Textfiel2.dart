import 'package:attendance_project/Component/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
class customTextfield2 extends StatelessWidget {
  String? text;
  IconData? icon;
  IconData? icon2;
  final String svgIconPath;
  customTextfield2({
    super.key,this.text,this.icon,this.icon2,required this.svgIconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
     // margin: EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
                blurRadius: 24,
                offset: const Offset(0, 4),
                spreadRadius: 0,
                color: const Color(0xff000000).withOpacity(.1))
          ]),
      child: TextFormField(
          decoration: InputDecoration(
              hintText: text.toString(),
              hintStyle:
              TextStyle(color: Color(0xffA5A5A5), fontSize: 17),
              prefixIcon:  Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: Icon(icon2),

              ),
              fillColor: Color(0xffFFFFFF),
              filled: true,
              suffixIcon: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgIcon(icon: SvgIconData(svgIconPath),color: blueColor,size: 13,),
              ),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none))),
    );
  }
}