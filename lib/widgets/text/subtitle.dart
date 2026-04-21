import 'package:flutter/material.dart';
import 'package:shopease/constants/colors.dart';

class SubtitleText extends StatelessWidget {

  String text;
  double fontSize;
  TextAlign? textAlign;
  SubtitleText({super.key, required this.text, required this.fontSize, this.textAlign = TextAlign.center });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: AppColors.subtitleTextColor
      ),
      textAlign: textAlign,
    );
  }
}