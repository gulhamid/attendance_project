import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

class customTextfield extends StatefulWidget {
  final String? text;
  final TextEditingController? controller;
  final IconData? icon;
  final IconData? icon2;
  String svgIconPath;

  customTextfield({
    Key? key,
    this.text,
    this.icon,
    this.icon2,
    required this.svgIconPath,
    this.controller,
  }) : super(key: key);

  @override
  _customTextfieldState createState() => _customTextfieldState();
}

class _customTextfieldState extends State<customTextfield> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      //margin: EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(
        color: Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            blurRadius: 4,
            offset: Offset(0,1),
            spreadRadius: 0,
            color: const Color(0xff00000014).withOpacity(0.1),
          ),
        ],
      ),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.icon2 != null ? !_isPasswordVisible : false,
        decoration: InputDecoration(
          hintText: widget.text?.toString(),

          hintStyle: TextStyle(color: Color(0xffCAC9C9), fontSize: 12),
          prefixIcon: Padding(
              padding: const EdgeInsets.all(13.0),
              child: SvgPicture.asset(widget.svgIconPath.toString())),

          // fillColor: Color(0xffFFFFFF),
          // filled: true,
          suffixIcon: widget.icon2 != null
              ? IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Color(0xff00BCD4),
                  ),
                  onPressed: () {
                    // Toggle password visibility
                    setState(() {
                      _isPasswordVisible  = !_isPasswordVisible;
                    });
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
        textAlign: TextAlign.start,
      ),
    );
  }
}
