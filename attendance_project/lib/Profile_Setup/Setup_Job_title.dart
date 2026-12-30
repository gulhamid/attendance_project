import 'package:attendance_project/Authentication/Login_Screen.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Profile_Setup/Choose_your_Department.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/Textfield.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class SetupJobScreen extends StatefulWidget {
  const SetupJobScreen({super.key});

  @override
  State<SetupJobScreen> createState() => _SetupJobScreenState();
}

class _SetupJobScreenState extends State<SetupJobScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: const CustamAppBar(text: "Setup Job title"),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset("image/rafiki.png",height: 258,)),
               const Text(
                    "Job title",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10,),
                   customTextfield(
                  text: "Enter your Job title",
                  svgIconPath: 'image/Svg/Vector.svg',
                ),
                const SizedBox(height: 10,),
                 const Text(
                    "Team leader",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                const SizedBox(height: 10,),
                   customTextfield(
                  text: "Choose your Team leader",
                  svgIconPath: 'image/Svg/Vector.svg',
                ),
                const SizedBox(height: 20,),
                buttoncustom(
                    context,
                    text: "Next",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  const ChooseDepartmentScreen(),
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