import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/pages/navigation.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';
import 'package:shopease/widgets/buttons/custom_outline_button.dart';
import 'package:shopease/widgets/text/heading.dart';
import 'package:shopease/widgets/text/subtitle.dart';

class OrderPlacedPage extends StatelessWidget {
  const OrderPlacedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: defaultPadding,
        child: Column(
          children: [
            LottieBuilder.asset(
              repeat: false,
              AppLottie.orderPlaced
            ),

            5.verticalSpace,
        
            HeadingText(
              text: "Thank You!",
              fontSize: 45.sp,
            ),
        
            SubtitleText(
              text: "Order placed successfully",
              fontSize: 20.sp,
            ),
            const Spacer(),
        
            CustomOutlineButton(
              title: "Continue",
              onTap: () {
                removeAllAndGotoPage(const ScreenNavigation(), context);
              },
            ),
            8.verticalSpace,
            CustomButton(
              bgColor: AppColors.primaryColor,
              title: "Order Details",
              onTap: () {
                
              },
            )
        
        
          ],
        ),
      ),
    );
  }
}