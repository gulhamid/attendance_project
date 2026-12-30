import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
import 'package:google_fonts/google_fonts.dart';
class buttoncustom2 extends StatefulWidget {
  final String svgIcon;
  String? text;
  void Function()? onTap;

  buttoncustom2({
    super.key,this.text, this.onTap,required this.svgIcon
  });

  @override
  State<buttoncustom2> createState() => _buttoncustomState();
}

class _buttoncustomState extends State<buttoncustom2> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(horizontal: 15),
        height: 56,
        width: double.infinity,
        decoration: BoxDecoration(
            color: Color(0xff3498D8),
            borderRadius: BorderRadius.circular(10)
        ),
        child:

        Row(mainAxisAlignment:MainAxisAlignment.center ,
          children: [
            SvgIcon(icon: SvgIconData(widget.svgIcon,),color: Colors.white,size: 21,),
            SizedBox(width: 6,),
            Text(widget.text.toString(),style: GoogleFonts.poppins(textStyle:TextStyle(color: Colors.white,fontSize: 16),),),
          ],
        ),

      ),
    );
  }
}
