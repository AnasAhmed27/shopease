import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shopease/constants/colors.dart';
import 'package:toastification/toastification.dart';






  double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }


  gotoPage(Widget page ,BuildContext context,{PageTransitionType transition = PageTransitionType.fade}){
    Navigator.push(context, PageTransition(child: page, type: transition));
  }


  removeAndGotoPage( Widget page,BuildContext context){
     Navigator.pushReplacement(context, PageTransition(child: page, type: PageTransitionType.fade));
  }


  removeAllAndGotoPage( Widget page ,BuildContext context){
    Navigator.pushAndRemoveUntil(context, PageTransition(child: page, type: PageTransitionType.fade), (route)=>false);
  }




  // displayMessage( message, ToastificationType type ,BuildContext context ){

  //   Toastification toast = Toastification();

  //   toast.show(
  //     context: context,
  //     autoCloseDuration: const Duration(seconds: 3),
  //     type: type,
  //     showProgressBar: false,
  //     title: Text(message),
  //     style: ToastificationStyle.flatColored,
  //     closeButtonShowType: CloseButtonShowType.none,
  //     boxShadow: const [
  //   BoxShadow(
  //     color: Color(0x07000000),
  //     blurRadius: 16,
  //     offset: Offset(0, 16),
  //     spreadRadius: 0,
  //   )
  // ],
      

  //   );

  // }


  displayMessage(String message,BuildContext context){
    var snackBar = 
      SnackBar(
        
        elevation: 0.2,
        content: Text(message),
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        behavior: SnackBarBehavior.floating,
      );
    
    ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(snackBar);
  }




  // showAlertDialouge( BuildContext context, {required String title, required content,required VoidCallback? onConfirm, } ){
  //   showDialog(
  //                       context: context, 
  //                       builder: (context) {
  //                         return AlertDialog(
  //                           title: Text(title),
  //                           content: Text(content),
  //                           actions: [
  //                             TextButton(
  //                               onPressed: () {
  //                                 Navigator.pop(context);
  //                               },
  //                               child: Text('No'),
  //                             ),
  //                             TextButton(
  //                               onPressed: onConfirm,
  //                               child: Text('Yes'),
  //                             )
  //                           ],
  //                         );
  //                       },
  //                     );
  // }




















