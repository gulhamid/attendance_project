import 'package:flutter/material.dart';


class Custom_Textfield_For_Profile extends StatefulWidget {
  final String text;
  final bool showGenderSelection;

  Custom_Textfield_For_Profile({
    required this.text,
    this.showGenderSelection = false,
  });

  @override
  _Custom_Textfield_For_ProfileState createState() =>
      _Custom_Textfield_For_ProfileState();
}

class _Custom_Textfield_For_ProfileState
    extends State<Custom_Textfield_For_Profile> {
  String? _selectedGender;
  String _hintText = "";

  @override
  void initState() {
    super.initState();
    _hintText = widget.text;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 9),
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            blurRadius: 24,
            offset: const Offset(0, 4),
            spreadRadius: 0,
            color: const Color(0xff000000).withOpacity(.1),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: _hintText,
                hintStyle: TextStyle(
                  color: Color(0xffA5A5A5),
                  fontSize: 17,
                ),
                fillColor: Color(0xffFFFFFF),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          if (widget.showGenderSelection && _selectedGender == null)
            InkWell(
              onTap: () {
                _showGenderSelectionDialog(context);
              },
          //     child: Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: SvgPicture.asset(
          //         TickIcon, // Replace with your SVG file path
          //         width: 24,
          //         height: 24,
          //         color: Colors.black, // Customize the icon color if needed
          //       ),
          //     ),
          //   ),
          // if (_selectedGender != null)
          //   InkWell(
          //     onTap: () {
          //       _showGenderSelectionDialog(context);
          //     },
          //     child: Padding(
          //       padding: const EdgeInsets.all(8.0),
          //       child: SvgPicture.asset(
          //         TickIcon, // Replace with your SVG file path
          //         width: 24,
          //         height: 24,
          //         color: Colors.black, // Customize the icon color if needed
          //       ),
          //     ),
            ),
        ],
      ),
    );
  }

  void _showGenderSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select Gender"),
          content: DropdownButton<String>(
            value: _selectedGender,
            onChanged: (String? newValue) {
              setState(() {
                _selectedGender = newValue;
                _hintText = newValue!;
              });
              Navigator.of(context).pop();
            },
            items: <String>['Male', 'Female', 'Other']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
