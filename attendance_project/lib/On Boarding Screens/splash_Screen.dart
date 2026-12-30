import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/On%20Boarding%20Screens/on_Boarding_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    
    // Navigate to another screen after 5 seconds
    Future.delayed(Duration(seconds: 5), () {
      // Replace 'NextPage' with the page you want to navigate to
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => OnBoardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              "image/Group 130.png",
              height: 186,
            ),
          ),
        ],
      ),
    );
  }
}


