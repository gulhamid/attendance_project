import 'package:attendance_project/Authentication/Succesfully_verified.dart';
import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  var OTP;
  TextEditingController otpcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: WhiteColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 30),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Image.asset("image/bro.png",height: size.height*0.32,width: size.width,)),
                const SizedBox(height: 20,),
                const Text("Verification",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                const Text("Enter the 4 digit code that we have sent via",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: greyColor),),
                const Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Text("email ****123@gmail.com.",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: greyColor),),
                   Text("Edit email?",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: blueColor),),
                  ],
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: PinCodeTextField(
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
                ),
                const SizedBox(height: 10,),
                buttoncustom(
                    context,
                    text: "Verify",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  const SuccesfullyverifiedScreen(),
                          ));
                    },
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Text("Didn’t receive code?",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500),),
                      SizedBox(width: 5,),
                      Text("Resend",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: blueColor),),
                      Spacer(),
                      Text("01:03",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w500,color: blueColor),)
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