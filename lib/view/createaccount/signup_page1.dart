
import 'package:flutter/material.dart';

class SignupPage1 extends StatefulWidget {
  const SignupPage1({super.key});

  @override
  State<SignupPage1> createState() => _SignupPage1State();
}

class _SignupPage1State extends State<SignupPage1> {
  @override
  Widget build(BuildContext context) {
    double height=MediaQuery.sizeOf(context).height; //844
    double width=MediaQuery.sizeOf(context).width; //390
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: width*(390/390),
            height: height*(52/844),
            decoration: BoxDecoration(
              color: Color(0xff088395),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: height*(60/844),
              bottom: height*(32/844),
            ),
            child: Container(
              width: width*(355/390),
              height: height*(700/844),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),

    );
  }
}