import 'package:attendance_project/Component/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; 

class CustomAppBar1 extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar1({super.key, required Color backgroundColor});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: WhiteColor,
      elevation: 0, 
      centerTitle: true, 
      title: Container(
        height: 35,
        width: 175,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              blurRadius: 16,
              offset: const Offset(6, 2),
              spreadRadius: 0,
              color: Colors.black.withOpacity(0.1),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Kohat, Pakistan',
            hintStyle: TextStyle(color: Color(0xff8E8E93), fontWeight: FontWeight.bold),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SvgPicture.asset(
                "image/Svg/location.svg",
                height: 18,
                width: 18,
              ),
            ),
            border: InputBorder.none,
          ),
          style: TextStyle(color: Colors.black),
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          radius: 20,
          backgroundColor: Color(0xffE6F8FB),
          child: SvgPicture.asset(
            "image/Svg/align-left.svg",
            width: 20,
            height: 20,
          ),
        ),
      ),
       actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xffE6F8FB),
            child: SvgPicture.asset(
              "image/Svg/notifaction.svg",
              width: 20,
              height: 20,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight); // Required to define AppBar height
}
