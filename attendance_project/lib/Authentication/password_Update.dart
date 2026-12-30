import 'package:attendance_project/Authentication/Verification_Screen.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class VerifiyScreen extends StatefulWidget {
  const VerifiyScreen({super.key});

  @override
  State<VerifiyScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<VerifiyScreen> {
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
              Text("Password Updated",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w500),),
              SizedBox(height: 20,),
              buttoncustom(
                  context,
                  text: "Proceed",
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  VerificationScreen(),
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