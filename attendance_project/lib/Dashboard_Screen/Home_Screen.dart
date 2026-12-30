import 'package:attendance_project/Dashboard_Screen/all_Activities.dart';
import 'package:attendance_project/custom_widgets/AppBar_Custam.dart';
import 'package:attendance_project/custom_widgets/Custam_BottomBar.dart';
import 'package:attendance_project/custom_widgets/homeContainer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar1(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    "Hi, Sami Dad",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 10),
                  SvgPicture.asset(
                    "image/Svg/hand.svg",
                    height: 32,
                    width: 32,
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      int selectedValue = 0; // Default selected value
                      return StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) {
                          return Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Container(
                              height: 250,
                              width: 329,
                              padding: const EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Sort By",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Text(
                                        "Last 7 days",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: selectedValue == 1
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: selectedValue == 1
                                              ? Colors.black
                                              : Colors.grey,
                                        ),
                                      ),
                                      const Spacer(),
                                      Radio<int>(
                                        value: 1,
                                        groupValue: selectedValue,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedValue = value!;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Last 3 months",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: selectedValue == 2
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: selectedValue == 2
                                              ? Colors.black
                                              : Colors.grey,
                                        ),
                                      ),
                                      const Spacer(),
                                      Radio<int>(
                                        value: 2,
                                        groupValue: selectedValue,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedValue = value!;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "Last 6 months",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: selectedValue == 3
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: selectedValue == 3
                                              ? Colors.black
                                              : Colors.grey,
                                        ),
                                      ),
                                      const Spacer(),
                                      Radio<int>(
                                        value: 3,
                                        groupValue: selectedValue,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedValue = value!;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
                child: Row(
                  children: [
                    const Text(
                      "Overview",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    const Text(
                      "Last 7 days",
                      style: TextStyle(
                          color: Color(0xff00BCD4),
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xff32CACC).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(7.0),
                        child: SvgPicture.asset(
                          "image/Svg/more.svg",
                          height: 16,
                          width: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        "image/Frame2.png",
                        height: 130,
                        width: 170,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20, left: 20),
                            child: SvgPicture.asset(
                              "image/Svg/arrow4.svg",
                              height: 16,
                              width: 16,
                            ),                    
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 20, top: 20),
                            child: Text(
                              "Present ",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff229940)),
                            ),
                          )
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 50, left: 20),
                        child: Text(
                          "30",
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff229940)),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Stack(
                    children: [
                      Image.asset(
                        "image/Frame1.png",
                        height: 130,
                        width: 170,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20, left: 20),
                            child: SvgPicture.asset(
                              "image/Svg/arrow3.svg",
                              height: 16,
                              width: 16,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 20, top: 20),
                            child: Text(
                              "Absent ",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xffFF7D75)),
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 50, left: 20),
                        child: Text(
                          "30",
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffFF7D75)),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Stack(
                    children: [
                      Image.asset(
                        "image/Frame3.png",
                        height: 130,
                        width: 170,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20, left: 20),
                            child: SvgPicture.asset(
                              "image/Svg/timer.svg",
                              height: 16,
                              width: 16,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 20, top: 20),
                            child: Text(
                              "Early check-out ",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xffEDAA48)),
                            ),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 50, left: 20),
                        child: Text(
                          "30",
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffEDAA48)),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Stack(
                    children: [
                      Image.asset(
                        "image/Frame4.png", ////////
                        height: 130,
                        width: 170,
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20, left: 20),
                            child: SvgPicture.asset(
                              "image/Svg/home (2).svg",
                              height: 16,
                              width: 16,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 20, top: 20),
                            child: Text(
                              "Work from home  ",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff6CB2B8)),
                            ),
                          )
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 50, left: 20),
                        child: Text(
                          "30",
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff6CB2B8)),
                        ),
                      )
                    ],
                  ),
                ],
              ),//////////
              const SizedBox(
                height: 27,
              ),
              const Text(
                    "Quick Actions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      CustamContainer(
                    color: Color(0xffF5FEFF),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "image/Svg/arrow4.svg",
                          height: 24,
                          width: 24,color: Color(0xf000BCD4),
                        ),
                        Text("Mark Attendance",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xff00BCD4)),)
                      ],
                    ),
                  ),
                  SizedBox(width: 10,),
                  CustamContainer(
                    color: Color(0xffFFF5F5),
                    child:Column(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "image/Svg/arrow3.svg",
                          height: 24,
                          width: 24,
                        ),
                        Text("Request Leave",style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Color(0xffFF7D75)),)

                      ],
                    ),
                  ),
                    ],
                  ),
              const SizedBox(
                height: 20,
              ),
               Row(
                children: [
                  Text(
                    "Activities",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AllActivityScreen(),));
                    },
                    child: Icon(
                      Icons.arrow_forward,
                      color: Color(0xff00BCD4),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "2024",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffA5A5A5)),
              ),
              ListView.builder(
                itemCount: 2,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Container(
                      height: 103,
                      width: 382,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(.4),
                              spreadRadius: 0,
                              blurRadius: 1,
                              offset: const Offset(1, 1), // Shadow offset
                            ),
                          ]),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 70,
                              width: 71,
                              decoration: BoxDecoration(
                                  color: const Color(0xff00BCD4),
                                  borderRadius: BorderRadius.circular(12)),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "16",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    "Nov",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500),
                                  )
                                ],
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 25),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text("Checked-In",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500)),
                                    SizedBox(
                                      width: 30,
                                    ),
                                    Text("Checked-Out",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500))
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text("09 : 00am",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff229940))),
                                    SizedBox(
                                      width: 50,
                                    ),
                                    Text("04 : 30am",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xffFF7972)))
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(),
    );
  }
}
