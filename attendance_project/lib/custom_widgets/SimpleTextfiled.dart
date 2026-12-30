import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextfield2 extends StatefulWidget {
  final String? text;
  final TextEditingController? controller;
  final String? svgIconPath; // For the prefix SVG icon
  final IconData? suffixIcon; // For the suffix regular icon

  CustomTextfield2({
    Key? key,
    this.text,
    this.svgIconPath, // Path for SVG icon
    this.suffixIcon, // Icon for the suffix
    this.controller,
  }) : super(key: key);

  @override
  _CustomTextfieldState createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield2> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: Offset(0, 1),
            spreadRadius: 0,
            color: const Color(0xff00000014).withOpacity(.1),
          ),
        ],
      ),
      child: TextFormField(
        controller: widget.controller,
        decoration: InputDecoration(
          hintText: widget.text?.toString(),
          hintStyle: TextStyle(color: Color(0xffCAC9C9), fontSize: 12),
          prefixIcon: widget.svgIconPath != null
              ? Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: SvgPicture.asset(
                    widget.svgIconPath.toString(), // Display SVG icon
                  ),
                )
              : null,
          suffixIcon: widget.suffixIcon != null
              ? Icon(
                  widget.suffixIcon, // Use the regular Icon for suffix
                  color: Colors.cyan, // Set icon color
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
