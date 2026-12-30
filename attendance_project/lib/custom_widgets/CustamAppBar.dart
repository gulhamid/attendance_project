import 'package:attendance_project/Component/colors.dart';
import 'package:flutter/material.dart';

class CustamAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String text;

  // Constructor
  const CustamAppBar({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Text(
        text, // Use the custom text passed from the widget
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: InkWell(
          onTap: () {
            Navigator.pop(context); // Define the pop action here
          },
          child: CircleAvatar(
            backgroundColor: Color(0xffCCE7EF),
            
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color:blueColor,
            ),
          ),
        ),
      ),
    );
  }

  // Implement PreferredSizeWidget to specify the size of the AppBar
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
