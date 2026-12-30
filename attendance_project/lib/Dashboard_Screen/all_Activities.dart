import 'package:flutter/material.dart';

class AllActivityScreen extends StatefulWidget {
  const AllActivityScreen({super.key});

  @override
  State<AllActivityScreen> createState() => _AllActivityScreenState();
}

class _AllActivityScreenState extends State<AllActivityScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Activities"),),
      body: const Padding(
        padding: EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Column(
          children: [
            Text("Recent activites",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w600),)
          ],
        ),
      ),
    );
  }
}