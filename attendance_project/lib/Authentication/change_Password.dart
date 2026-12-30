import 'package:attendance_project/Authentication/Otp_Screen.dart';
import 'package:attendance_project/Authentication/password_Update.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/Textfield.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: CustamAppBar(text: "Update password"),
     body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25,),
            const Text("Your new password must be different from\nprevious used password.",
            style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.grey),),
             const SizedBox(height: 30,),
              const Text(
                  "Enter password",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                customTextfield(
                text: "Re-type your password...",
                svgIconPath: 'image/Svg/lock.svg',
                icon2: Icons.visibility,
              ),
               SizedBox(height: 10,),
              Text("Confirm password", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
               customTextfield(
                text: "Re-type your password...",
                svgIconPath: 'image/Svg/lock.svg',
                icon2: Icons.visibility,
              ),
                const SizedBox(
                  height: 30,
                ),
               buttoncustom(
                  context,
                  text: "Continue",
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  VerifiyScreen(),
                        ));
                  },
                ),
          ],
        ),
      ),
    );
  }
}