import 'package:attendance_project/Authentication/Sign_Screen.dart';
import 'package:attendance_project/custom_widgets/buttonCustom.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController _pageController = PageController();
  int currentPage = 0;

  List<Map<String, String>> onboardingData = [
    {
      "image": "image/5757169_2965739 1.png",
      "title": "Team Discussion",
      "subtitle": "Share ideas, assign tasks, and chat with\nyour team."
    },
    {
      "image": "image/7191119_3569282 1.png",
      "title": "Track Your Progress",
      "subtitle": "Stay informed with detailed analytics and\nreports."
    },
    {
      "image": "image/Group 131.png",
      "title": "Fast Collaboration",
      "subtitle":
          "Chat, call, and share updates instantly, no\nmatter where you are."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          SizedBox(
            height: 400,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemCount: onboardingData.length,
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      onboardingData[index]["image"]!,
                      height: 263,
                      width: 383,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      onboardingData[index]["title"]!,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      onboardingData[index]["subtitle"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 0; i < 3; i++) ...[
                Container(
                  margin: EdgeInsets.all(4),
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                      color: currentPage == i
                          ? const Color(0xff00BCD4)
                          : const Color(0xffD9F5F9),
                      shape: BoxShape.circle),
                )
              ]
            ],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: buttoncustom(
              context,
              text: "Get Started",
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignUp(),
                    ));
              },
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          const Text(
            "Skip",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(
            height: 40,
          ),
        ],
      ),
    );
  }
}
