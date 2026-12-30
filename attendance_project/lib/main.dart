import 'package:attendance_project/Dashboard_Screen/Home_Screen.dart';
import 'package:attendance_project/Dashboard_Screen/practis.dart';
import 'package:attendance_project/On%20Boarding%20Screens/splash_Screen.dart';
import 'package:flutter/material.dart';

import 'Profile_Setup/pratac.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
     home: 
     //ProductDetailAnimation(),
    //SetupJobScreen(),
     
    SplashScreen(),
    );
  }
}
