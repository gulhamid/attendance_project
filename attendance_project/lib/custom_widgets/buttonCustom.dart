import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
class buttoncustom extends StatefulWidget {

  String? text;
  void Function()? onTap;
  final bool isLoading;
   buttoncustom(BuildContext , {
    super.key,this.text, this.onTap,this.isLoading=false,
  });

  @override
  State<buttoncustom> createState() => _buttoncustomState();
}

class _buttoncustomState extends State<buttoncustom> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        alignment: Alignment.center,
        //margin: EdgeInsets.symmetric(horizontal: 15),
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xff00BCD4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (widget.isLoading)
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            if (!widget.isLoading)
              Center(
                child: Text(
                  widget.text ?? '',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(color: Colors.white, fontSize: 18,fontWeight: FontWeight.w500),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
