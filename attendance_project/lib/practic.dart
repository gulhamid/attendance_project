// import 'package:attendance_project/Component/colors.dart';
// import 'package:attendance_project/custom_widgets/AppBar_Custam.dart';
// import 'package:attendance_project/custom_widgets/Custam_BottomBar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen>
//     with SingleTickerProviderStateMixin {
//   int selectedIndex = 0;
//   late AnimationController _controller;
//   late Animation<double> _animation;
//   bool isAnimating = false; // Track whether animation has started
//   bool isComplete = false; // Track whether the animation is complete

//   @override
//   void initState() {
//     super.initState();
//     // Initialize the animation controller with vsync
//     _controller = AnimationController(
//       duration: const Duration(seconds: 2), // Duration for the progress to fill
//       vsync: this, // Use SingleTickerProviderStateMixin for vsync
//     );

//     // Define the animation for the progress indicator
//     _animation = Tween<double>(begin: 0, end: 1).animate(_controller)
//       ..addListener(() {
//         setState(() {}); // Rebuild to update progress
//       })
//       ..addStatusListener((status) {
//         if (status == AnimationStatus.completed) {
//           setState(() {
//             isAnimating = false; // Reset when animation is complete
//             isComplete = true; // Mark the animation as complete
//           });
//         }  
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose(); // Dispose controller to avoid memory leaks
//     super.dispose();
//   }

//   void _startAnimation() {
//     setState(() {
//       isAnimating = true; // Start animation and change color immediately
//       isComplete = false; // Reset completion state when re-triggered
//     });
//     _controller.forward(); // Start the animation when tapped
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: const CustomAppBar1(
//           backgroundColor:
//               Colors.white), // Assuming CustomAppBar1 is correctly imported
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Center(
//             child: Text(
//               "7:56am",
//               style: TextStyle(fontSize: 44, fontWeight: FontWeight.w500),
//             ),
//           ),
//           const SizedBox(
//             height: 7,
//           ),
//           Center(
//             child: GestureDetector(
//               onTap: _startAnimation,
//               child: Stack(
//                 alignment: Alignment.center, // Aligns the widgets to the center
//                 children: [
//                   SizedBox(
//                     height: 200,
//                     width: 200,
//                     child: CircularProgressIndicator(
//                       color:
//                           const Color(0xff00BCD4), // Set this color statically
//                       backgroundColor: Colors.blueGrey.shade50,
//                       value: _animation.value, // Use animation value
//                       strokeWidth: 8,
//                     ),
//                   ),
//                   // This is the container inside the circular indicator
//                   Container(
//                     width: 170,
//                     height: 170,  
//                     decoration: BoxDecoration(
//                       // Change color to blue only once when animation is complete
//                       color: isComplete
//                           ? const Color(0xff00BCD4)
//                           : const Color(0xffEDEDED),
//                       shape: BoxShape.circle, // Makes the container circular
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           height: 79,
//                           width: 79,
//                           decoration: BoxDecoration(
//                             color:
//                                 isComplete ? Colors.white : Color(0xffD9D9D9),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Padding(
//                               padding: const EdgeInsets.all(15.0),
//                               child: Icon(
//                                 Icons.login_outlined,
//                                 size: 50,
//                                 color: isComplete
//                                     ? Color(0xff00BCD4)
//                                     : Colors.grey,
//                               )),
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           "Check In",
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.w600,
//                             color: isComplete ? Colors.white : Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(
//             height: 24,
//           ),
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircleAvatar(
//                 backgroundColor: const Color(0xffD9F5F9),
//                 child: SvgPicture.asset(
//                   "image/Svg/location.svg",
//                 ),
//               ),
//               const SizedBox(
//                 width: 10,
//               ),
//               const Text(
//                 "You are not in Office reach",
//                 style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: greyColor),
//               )
//             ],
//           ),
//           const SizedBox(
//             height: 24,
//           ),
//           SizedBox(
//             height: 100,
//             child: ListView.builder(
//               padding: const EdgeInsets.only(left: 18),
//               scrollDirection: Axis.horizontal,
//               itemCount: 3,
//               itemBuilder: (context, index) {
//                 return GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedIndex = index;
//                     });
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(horizontal: 9),
//                     width: 100,
//                     decoration: BoxDecoration(
//                       color: selectedIndex == index
//                           ? const Color(0xff00BCD4)
//                           : WhiteColor,
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 1,
//                           offset: const Offset(0, 1),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           height: 37,
//                           width: 37,
//                           decoration: BoxDecoration(
//                             color: selectedIndex == index
//                                 ? Colors.white
//                                 : const Color(0xffD9F5F9),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: SvgPicture.asset(
//                               "image/Svg/arrow.svg",
//                               color: const Color(0xff00BCD4),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Text(
//                           "Checkout",
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                             color: selectedIndex == index
//                                 ? Colors.white
//                                 : Colors.grey,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: CustomBottomNavigationBar(),
//     );
//   }
// }
