import 'package:flutter/material.dart';

class Go{
  static to(BuildContext context,Widget targatclass){
    Navigator.push(context, MaterialPageRoute(builder: (context) => targatclass,));
  }
}