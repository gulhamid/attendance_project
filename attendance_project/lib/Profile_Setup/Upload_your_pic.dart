import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Profile_Setup/Choose_your_Department.dart';
import 'package:attendance_project/Profile_Setup/Review_Screen.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

class UploadPicScreen extends StatefulWidget {
  const UploadPicScreen({super.key});

  @override
  State<UploadPicScreen> createState() => _UploadPicScreenState();
}

class _UploadPicScreenState extends State<UploadPicScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: const CustamAppBar(text: "Upload your pic"),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset("image/rafiki3.png",height: 258,)),
            const SizedBox(height: 20,),
            const Text("Upload your image",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
           
           Center(
             child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
              backgroundColor:Color(0xffD9F5F9),
              radius: 50,
              child: SvgPicture.asset("image/Svg/user.svg",height: 30,)
                       ),
                       CircleAvatar(
              backgroundColor:blueColor,
              radius: 20,
              child: SvgPicture.asset("image/Svg/Group (1).svg",)
                       ),
                       
              ],
             ),
           ),
            const SizedBox(height: 20,),
           buttoncustom(
                    context,
                    text: "Upload Image",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  ReviewScreen(),
                          ));
                    },
                  ),
          ],
        ),
      ),
    );
  }
}