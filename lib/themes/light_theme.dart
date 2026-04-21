import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';

ThemeData lightTheme = ThemeData.light().copyWith(

  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),

  cardTheme: CardTheme(
    surfaceTintColor: Colors.transparent,
    color: Colors.white
  ),

  dialogTheme: DialogTheme(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15)
    )
  ),


  inputDecorationTheme: InputDecorationTheme(

                      fillColor: Colors.grey.shade100,
                  filled: true,




        border: InputBorder.none,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8), // Adjust the value as needed
          borderSide: BorderSide(color: AppColors.primaryColor, width: 0.7)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8), // Adjust the value as needed
          borderSide: BorderSide(color: AppColors.primaryColor, width: 0.7) 
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8), // Adjust the value as needed
          borderSide: const BorderSide(color: Colors.red, width: 0.7) 
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8), // Adjust the value as needed
          borderSide: const BorderSide(color: Colors.red, width: 0.7) 
        ),


        contentPadding: const EdgeInsets.symmetric(vertical: 5),
        hintStyle: TextStyle(color: Colors.grey.shade400)

  ),

  textSelectionTheme: TextSelectionThemeData(
    cursorColor: AppColors.primaryColor
  ),

  canvasColor: AppColors.imgBgColor,


  chipTheme: ChipThemeData(
    backgroundColor: MaterialStateColor.resolveWith((states) =>Colors.grey.shade200),
  )


  





);


