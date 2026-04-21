import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';

class AddToCartBar extends StatelessWidget {
  
  String title;
  Color bgColor;
  int totalPrice;
  VoidCallback onTap;



  AddToCartBar({super.key, required this.title, required this.totalPrice, required this.onTap, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      elevation: 20,
      child: SizedBox(
        
        height: 85.h,
        width: double.infinity,
        child: Padding(
          padding: defaultPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
          
              // -- TOTAL PRICE
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Total price", style: TextStyle(color: Colors.grey,fontSize: 15.sp),),
                    Text("\$$totalPrice", style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.w600),)
                  ],
                ),
              ),
          
              
          
              // -- CHECKOUT BUTTON
              Expanded(
                flex: 2,
                child: CustomButton(
                  bgColor: bgColor,
                  onTap:onTap,
                  title: title,
          
                ),
              )
          
            ],
          ),
        ),
      
      ),
    );
  }
}