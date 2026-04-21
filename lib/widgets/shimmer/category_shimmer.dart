
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shopease/constants/colors.dart';

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({super.key});



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
       Expanded(
         child: SizedBox(
           height: 60.h,
           width: 60.w,
           child: Shimmer.fromColors(
            baseColor: Colors.grey.shade100,
            highlightColor: Colors.grey.shade300,
             child: Card(
              color: AppColors.primaryColor.withOpacity(0.2),
               elevation: 0,
               
             ),
           ),
         ),
       ),
    
    
    
      ],
    );
  }
}

