import 'package:attendance_project/Authentication/change_Password.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  var OTP;
  TextEditingController otpcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: CustamAppBar(text: "OTP received"),
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             const SizedBox(height: 25,),
               const Text("We just sent you an email with  4 digit code\nlooks like very soon you will be logged in!",
              style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.grey),),
              SizedBox(height: 20,),
              PinCodeTextField(
                controller: otpcontroller,
                appContext: context,
                length: 4,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(10),
                  fieldHeight: 50,
                  fieldWidth: 60,
                  inactiveColor: Colors.grey, // Inactive border color
                  activeColor: Colors.grey, // Active border color
                  selectedColor: Colors.grey, // Selected border color
                  activeFillColor: Colors.white, // Active background fill color
                  inactiveFillColor: Colors.white, // Inactive background fill color
                  selectedFillColor: Colors.white, // Selected background fill color
                  activeBoxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.5), // Shadow color
                      blurRadius: 24,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                backgroundColor: Colors.transparent, // Ensuring no background color hides it
                enableActiveFill: true, // Enable background fill color for active state
                animationDuration: Duration(milliseconds: 300),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    OTP = value;
                  });
                },
              ),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Resend",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: blueColor),),
                  Text(" in 60 seconds",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400),)
                ],
              ),
              SizedBox(height: 20,),
                buttoncustom(
                  context,
                  text: "Verify",
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>  UpdatePasswordScreen(),
                        ));
                  },
                ),
          ],
        ),
      ),
    );
  }
}