import 'package:attendance_project/Authentication/Otp_Screen.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/Textfield.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class forgotPasswordScreen extends StatefulWidget {
  const forgotPasswordScreen({super.key});

  @override
  State<forgotPasswordScreen> createState() => _forgotPasswordScreenState();
}

class _forgotPasswordScreenState extends State<forgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: const CustamAppBar(text: "Forgot your password?"),
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25,),
            const Text("Don’t worry,it happens to the best of us we’ll\nhelp you reset your password",
            style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.grey),),
             const SizedBox(height: 30,),
              const Text(
                  "Email",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                customTextfield(
                  text: "Enter your Email...",
                  svgIconPath: 'image/Svg/Letter.svg',
                ),
                const SizedBox(
                  height: 30,
                ),
               buttoncustom(
                  context,
                  text: "Verify",
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  OtpScreen(),
                        ));
                  },
                ),
          ],
        ),
      ),
    );
  }
}