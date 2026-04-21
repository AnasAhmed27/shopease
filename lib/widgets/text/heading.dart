import 'package:flutter/material.dart';

class HeadingText extends StatelessWidget {
  String text;
  double fontSize;
  HeadingText({super.key, required this.text, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}