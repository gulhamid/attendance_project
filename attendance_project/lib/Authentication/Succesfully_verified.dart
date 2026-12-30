import 'package:attendance_project/Authentication/Login_Screen.dart';
import 'package:attendance_project/Authentication/Verification_Screen.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Profile_Setup/Setup_Job_title.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class SuccesfullyverifiedScreen extends StatefulWidget {
  const SuccesfullyverifiedScreen({super.key});

  @override
  State<SuccesfullyverifiedScreen> createState() => _SuccesfullyverifiedScreenState();
}

class _SuccesfullyverifiedScreenState extends State<SuccesfullyverifiedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,),
        child: SafeArea(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(child: Image.asset("image/pana.png",height: 252,width: 242,)),
              SizedBox(height: 20,),
              Text("Succesfully verified",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500),),
              SizedBox(height: 20,),
              buttoncustom(
                  context,
                  text: "Proceed",
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  SetupJobScreen(),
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