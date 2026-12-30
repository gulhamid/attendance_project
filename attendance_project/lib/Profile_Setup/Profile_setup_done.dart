import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Dashboard_Screen/Home_Screen.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class ProfilesetupdoneScreen extends StatefulWidget {
  const ProfilesetupdoneScreen({super.key});

  @override
  State<ProfilesetupdoneScreen> createState() => _ProfilesetupdoneScreenState();
}

class _ProfilesetupdoneScreenState extends State<ProfilesetupdoneScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      appBar: const CustamAppBar(text: "Profile setup done",),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              //crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset("image/complete-list.png",height: 250,width: 263,),
                const SizedBox(height: 20,),
              const Text("Profile Successfully Created",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
              const SizedBox(height: 20,),
              buttoncustom(
                      context,
                      text: "Continue",
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  HomeScreen(),
                            ));
                      },
                    ),
              ],
            ),
          ),
        ),
      ),
       
    );
    
  }
}











