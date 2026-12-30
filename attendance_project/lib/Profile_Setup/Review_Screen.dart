import 'package:attendance_project/Component/colors.dart';
import 'package:attendance_project/Profile_Setup/Edit_Profile.dart';
import 'package:attendance_project/custom_widgets/CustamAppBar.dart';
import 'package:attendance_project/custom_widgets/SimpleTextfiled.dart';
import 'package:attendance_project/custom_widgets/Textfield.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WhiteColor,
      appBar: const CustamAppBar(text: "Review"),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: Image.asset(
                "image/rafiki4.png",
                height: 258,
              )),
              const SizedBox(
                height: 20,
              ),
              const Text(
                "Profile pic",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 20,
              ),
              Center(
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                        backgroundColor: const Color(0xffD9F5F9),
                        radius: 50,
                        child: SvgPicture.asset(
                          "image/Svg/user.svg",
                          height: 30,
                        )),
                    CircleAvatar(
                        backgroundColor: blueColor,
                        radius: 20,
                        child: SvgPicture.asset(
                          "image/Svg/Frame (2).svg",
                          height: 20,
                        )),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                "Job title",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 10,
              ),
              customTextfield(
                text: "UI UX Designer",
                svgIconPath: 'image/Svg/Vector.svg',
                icon: Icons.keyboard_arrow_down,
              ),
              const SizedBox(
                height: 20,
              ),
              const Text(
                "Department",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextfield2(
              text: "UX Designing",
              svgIconPath: 'image/Svg/Frame (1).svg',
              suffixIcon: Icons.keyboard_arrow_down ,
               ),
              const SizedBox(
                height: 20,
              ),
              buttoncustom(
                context,
                text: "Proceed",
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileScreen(),
                      ));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
