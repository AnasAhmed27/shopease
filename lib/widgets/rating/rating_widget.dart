import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';

class RatingStars extends StatelessWidget {
  final double rating;

  const RatingStars({
    Key? key,
    required this.rating,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        rating.floor(), // Use the integer part of the rating
        (index) => Icon(
          FluentIcons.star_24_filled,
          color: AppColors.secondaryColor,
          size: 20.sp,
        ),
      ),
    );
  }
}