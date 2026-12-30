import 'package:attendance_project/Authentication/Login_Screen.dart';
import 'package:attendance_project/Authentication/Verification_Screen.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../custom_widgets/Textfield.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool _isChecked = false;

  @override

  //frist container

  Widget build(BuildContext context) {
    var mediaquerry = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 30,
                ),
                const Text(
                  "Create your Account",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  "Full Name",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  height: 10,
                ),
                customTextfield(
                  text: "Write your Full name here...",
                  svgIconPath: 'image/Svg/user.svg',
                ),
                const SizedBox(
                  height: 10,
                ),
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
                  height: 10,
                ),
                const Text(
                  "Password",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                customTextfield(
                  text: "Enter your Password...",
                  icon2: Icons.visibility_off_outlined,
                  svgIconPath: 'image/Svg/lock.svg',
                ),
                const SizedBox(
                  height: 10,
                ),
                const Text(
                  "Confirm Password",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                customTextfield(
                  text: "Re-type your password",
                  icon2: Icons.visibility_off_outlined,
                  svgIconPath: 'image/Svg/lock.svg',
                ),
                Row(
                  children: [
                    Checkbox(
                      // fillColor: MaterialStateProperty.all(Color(0xffB0BEC5)), // Color of the checkbox when unchecked
                      activeColor: const Color(0xff00BCD4), // Color when checked
                      //checkColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                            color: Color(0xffB0BEC5)), // Border color
                        borderRadius: BorderRadius.circular(2), // Border radius
                      ),
                      value: _isChecked, // The value should be a boolean
                      onChanged: (bool? value) {
                        setState(() {
                          _isChecked =
                              value ?? false; // Update the checkbox state
                        });
                      },
                    ),
                    
                    const Text(
                      "I agree with privacy policy",
                      style: TextStyle(color: Colors.grey),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                buttoncustom(
                  context,
                  text: "Sign up",
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  VerificationScreen(),
                        ));
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Or sign up using",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff00BCD4)),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "image/facbook.png",
                      height: 70,
                    ),
                    Image.asset(
                      "image/google.png",
                      height: 70,
                    )
                  ],
                ),
                const SizedBox(height: 10,),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?",style: TextStyle(fontSize: 16),),
                    Text(" Sign in",style: TextStyle(fontSize: 16,color: Color(0xff00BCD4)),),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
