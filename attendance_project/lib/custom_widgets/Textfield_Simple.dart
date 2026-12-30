import 'package:flutter/material.dart';

class CustomTextField3 extends StatelessWidget {
TextEditingController? controller;
   CustomTextField3({this.controller,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 14),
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
        controller: controller,
          decoration: InputDecoration(
              fillColor: Color(0xffFFFFFF),
              filled: true,
              //suffixIcon: Icon(icon2,color: Color(0xffA5A5A5),),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none))),
    );
  }
}