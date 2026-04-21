import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';

ThemeData darkTheme = ThemeData.dark().copyWith(
    appBarTheme: AppBarTheme(
        backgroundColor: DarkAppColors.primaryColor,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20.sp),
        iconTheme: IconThemeData(color: Colors.white)),
    scaffoldBackgroundColor: DarkAppColors.primaryColor,
    bottomNavigationBarTheme:
        BottomNavigationBarThemeData(backgroundColor: Color(0xff011111)),
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
    dialogTheme: DialogTheme(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
    inputDecorationTheme: InputDecorationTheme(
        fillColor: Color(0xff023434),
        filled: true,
        border: InputBorder.none,
        enabledBorder: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8), // Adjust the value as needed
            borderSide: BorderSide(color: AppColors.primaryColor, width: 0.7)),
        focusedBorder: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8), // Adjust the value as needed
            borderSide: BorderSide(color: AppColors.primaryColor, width: 0.7)),
        errorBorder: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8), // Adjust the value as needed
            borderSide: const BorderSide(color: Colors.red, width: 0.7)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(8), // Adjust the value as needed
            borderSide: const BorderSide(color: Colors.red, width: 0.7)),
        contentPadding: const EdgeInsets.symmetric(vertical: 5),
        hintStyle: TextStyle(color: Colors.grey.shade400)),
    textSelectionTheme:
        TextSelectionThemeData(cursorColor: AppColors.primaryColor),
    cardColor: AppColors.primaryColor.withOpacity(0.09),
    canvasColor: DarkAppColors.primaryColor.withOpacity(0.5),
    listTileTheme:
        ListTileThemeData(textColor: Colors.white, iconColor: Colors.white),
    bottomSheetTheme:
        BottomSheetThemeData(backgroundColor: DarkAppColors.primaryColor),
    chipTheme: ChipThemeData(backgroundColor: DarkAppColors.cardColor),
    bottomAppBarTheme: BottomAppBarTheme(color: Color(0xff011111)));
