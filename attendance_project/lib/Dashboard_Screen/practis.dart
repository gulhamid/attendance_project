import 'package:attendance_project/custom_widgets/homeContainer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class home2Screen extends StatefulWidget {
  const home2Screen({super.key});

  @override
  State<home2Screen> createState() => _home2ScreenState();
}

class _home2ScreenState extends State<home2Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Column(
       
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
            Image.asset("image/Frame1.png",height: 139,width: 182,),
            Text("data")
            ],
          )
        ],
      ),
    );
  }
}

//  SvgPicture.asset(
//                                   "image/Svg/home (2).svg",
//                                   height: 16,
//                                   width: 16,
//                                 ),