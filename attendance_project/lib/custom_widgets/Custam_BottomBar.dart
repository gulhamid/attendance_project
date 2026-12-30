import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  @override
  _CustomBottomNavigationBarState createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState
    extends State<CustomBottomNavigationBar> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: Container(
        height: 70, // Set the height of the container for the navigation bar
        color: Color(0xff00BCD4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildIconWithLabel(
              "image/Svg/dashbord1.svg",
              "Dashboard",
              _selectedIndex == 0,
              0,
            ),
            _buildIconWithLabel(
              "image/Svg/dashbord2.svg",
              "Attendance",
              _selectedIndex == 1,
              1,
            ),
            _buildIconWithLabel(
              "image/Svg/dashbord3.svg",
              "Timesheets",
              _selectedIndex == 2,
              2,
            ),
            _buildIconWithLabel(
              "image/Svg/dashbord4.svg",
              "Profile",
              _selectedIndex == 3,
              3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconWithLabel(String iconPath, String label, bool isSelected, int index) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          isSelected
              ? Container(
                  height: 35,
                  width: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xffFFFFFFE5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgIcon(
                      icon: SvgIconData(iconPath),
                      color: const Color(0xff00BCD4),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgIcon(
                    icon: SvgIconData(iconPath),
                    color: Colors.white38,
                  ),
                ),
          SizedBox(height: 4), // Spacing between icon and text
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white38,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
