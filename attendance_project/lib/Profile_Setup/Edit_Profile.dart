import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Profile_Setup/Profile_setup_done.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: CustamAppBar(text: "Edit Profile"),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             const SizedBox(
                  height: 20,
                ),
                const Text(
                  "Edit Profile pic",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                          backgroundColor: Color(0xffD9F5F9),
                          radius: 50,
                          child: SvgPicture.asset(
                            "image/Svg/user.svg",
                            height: 30,
                          )),
                      CircleAvatar(
                          backgroundColor: blueColor,
                          radius: 20,
                          child: SvgPicture.asset(
                            "image/Svg/Group (1).svg",
                            height: 20,
                          )),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                 buttoncustom(
                    context,
                    text: "Continue",
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  ProfilesetupdoneScreen(),
                          ));
                    },
                  ),
          ],
        ),
      ),
          );
  }
}