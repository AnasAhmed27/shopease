import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {

  String title;
  Color bgColor;
  VoidCallback onTap;
  bool isLoading;


  CustomButton({super.key, 
    required this.title,
    required this.bgColor,
    required this.onTap,
    this.isLoading = false
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
              width: double.infinity,
              height: 40.h ,

              child: ElevatedButton(
                
                onPressed: onTap,

                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  
                  shadowColor: Colors.transparent,
                  backgroundColor: bgColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
      
                child: isLoading?  SizedBox.square( dimension: 25.r  ,child: const CircularProgressIndicator(color: Colors.white, ))  : Text(title  ,style: TextStyle(color: Colors.white, fontSize: 15.sp),),
              ),
            );
  }
}