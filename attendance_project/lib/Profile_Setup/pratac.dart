// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int? _selectedValue; // Variable to store the selected radio value

//   void _showDialog() {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: Text("Selected"),
//         content: StatefulBuilder(
//           builder: (BuildContext context, StateSetter setState) {
//             return Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ListTile(
//                   title: Text("PDF"),
//                   leading: Radio<int>(
//                     value: 1,
//                     groupValue: _selectedValue,
//                     onChanged: (int? value) {
//                       setState(() {
//                         _selectedValue = value;
//                       });
//                     },
//                   ),
//                 ),
//                 ListTile(
//                   title: Text("SVG"),
//                   leading: Radio<int>(
//                     value: 2,
//                     groupValue: _selectedValue,
//                     onChanged: (int? value) {
//                       setState(() {
//                         _selectedValue = value;
//                       });
//                     },
//                   ),
//                 ),
//                 ListTile(
//                   title: Text("PNG"),
//                   leading: Radio<int>(
//                     value: 3,
//                     groupValue: _selectedValue,
//                     onChanged: (int? value) {
//                       setState(() {
//                         _selectedValue = value;
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Close the dialog
//             },
//             child: Text("OK"),
//           ),
//         ],
//       );
//     },
//   );
// }


//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Padding(
//           padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
//           child: Column(
//             children: [
//               GestureDetector(
//                 onTap: _showDialog, // Show dialog on tap
//                 child: Container(
//                   height: 60,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: const Color.fromARGB(255, 235, 232, 232),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Row(
//                     children: [
//                       SizedBox(width: 15),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: SvgPicture.asset("image/Svg/Vector.svg"),
//                       ),
//                       SizedBox(width: 15),
//                       Text("selectFile"),
//                       Spacer(),
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Icon(Icons.select_all),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:sliding_up_panel/sliding_up_panel.dart';

// class SlidingUpPanelExample extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.cyan,
//       appBar: AppBar(
//         title: const Text('Sliding Up Panel Example'),
//       ),
//       body: Stack(
//         children: [
//           const Center(
//             child: Text("Main Content Here"),
//           ),
//           SlidingUpPanel(
//             minHeight: 550,
//             maxHeight: 550,
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(60),
//               topRight: Radius.circular(60),
//             ),
//             panel: Column(
//              // mainAxisAlignment: MainAxiflsAlignment.center,
//               children: [
//                 Positioned(
//                   bottom: 10,
//                   child: CircleAvatar(
//                     backgroundColor: Color(0xffBCCDE947),
//                     radius: 40,
//                     child: Image.asset("image/google.png",height: 80,),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ProductDetailAnimation extends StatefulWidget {
  const ProductDetailAnimation({
    super.key,
  });

  @override
  State<ProductDetailAnimation> createState() => _ProductDetailAnimationState();
}

class _ProductDetailAnimationState extends State<ProductDetailAnimation>
    with SingleTickerProviderStateMixin {
  bool up = false;
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
      reverseDuration: const Duration(milliseconds: 2300),
    )..addStatusListener((AnimationStatus status) {
        if (status == AnimationStatus.completed) controller.reverse();
        if (status == AnimationStatus.dismissed) controller.forward();
      });

    controller.forward();
  }

  @override
  void dispose() {
    // Dispose of the AnimationController
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 35),
      child: SizedBox(
          height: 150,
          width: double.infinity,
          child: SlideTransition(
              position: Tween<Offset>(
                      begin: const Offset(0, -0.1), end: const Offset(0, 0.24))
                  .animate(controller),
              child: Image.asset('image/rafiki.png'))),
    );
  }
}
