import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Profile_Setup/Upload_your_pic.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/SimpleTextfiled.dart';
import 'package:attendance_project/custom_widgets/Textfield.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class ChooseDepartmentScreen extends StatefulWidget {
  const ChooseDepartmentScreen({super.key});

  @override
  State<ChooseDepartmentScreen> createState() => _ChooseDepartmentScreenState();
}

class _ChooseDepartmentScreenState extends State<ChooseDepartmentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: const CustamAppBar(text: "Choose your Department"),
       body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset("image/rafiki2.png",height: 258,)),
                const SizedBox(height: 10,),
                 const Text(
                    "Department",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                const SizedBox(height: 10,),
               CustomTextfield2(
                text: "Choose your department",
              svgIconPath: 'image/Svg/Frame (1).svg',
              suffixIcon: Icons.keyboard_arrow_down ,  
               ),
                const SizedBox(height: 20,),
                buttoncustom(
                    context,
                    text: "Next",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  const UploadPicScreen(),
                          ));
                    },
                  ),
            ],
          ),
        ),
      ),
    );
  }
}