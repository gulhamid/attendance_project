import 'package:attendance_project/Authentication/forgot_password.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/custom_widgets/Textfield.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    var mediaquerry = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: WhiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 30,
              ),
              const Text(
                "Sign in to your\nAccount to get Started",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 20,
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
                svgIconPath: 'image/Svg/lock.svg',
                icon2: Icons.visibility_off_outlined,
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
                    "Remember me",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Spacer(),
                  InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const forgotPasswordScreen(),
                            ));
                      },
                      child: Text(
                        "Forgot password?",
                        style: TextStyle(
                            color: blueColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      )),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              buttoncustom(
                context,
                text: "Sign up",
                // onTap: () {
                //   Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //         builder: (context) => const forgotPasswordScreen(),
                //       ));
                // },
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
              const SizedBox(
                height: 10,
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have an account?",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    " Sign in",
                    style: TextStyle(fontSize: 16, color: Color(0xff00BCD4)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
