import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/images.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/notification_service/notification_service.dart';
import 'package:shopease/models/notification_model.dart';
import 'package:shopease/pages/auth/login.dart';
import 'package:shopease/pages/auth/signup.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';
import 'package:shopease/widgets/buttons/custom_outline_button.dart';
import 'package:shopease/widgets/text/subtitle.dart';
import 'package:shopease/widgets/text/heading.dart';







// Future _firebaseMessagingBackgroundHandler(RemoteMessage message)async{


// }




class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});
  

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  NotificationService notificationService = NotificationService();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    notificationService.requestNotificationPersmission();
    notificationService.firebaseInit(context);
    notificationService.isTokenRefresh();
    // notificationService
    // .getDeviceToken()
    // .then((value){
    //   print("/////////////////////////////////////////////Device Token: $value");
    // });
  }

  // late FirebaseMessaging _messaging;
  // int _totalNotifications = 0;
  // late PushNotification _notification;

  // void registerNotification()async{
  //    await Firebase.initializeApp();
  //    _messaging = FirebaseMessaging.instance;

  //    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);


  //    NotificationSettings settings = await _messaging.requestPermission(
  //     alert: true,
  //     badge: true,
  //     provisional: false,
  //     sound: true
  //    );


  //    if (settings.authorizationStatus == AuthorizationStatus.authorized) {

  //     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  //       print("Message title : ${message.notification!.title}");

  //       // -- PARSE THE NOTIFICATION
  //       PushNotification pushNotification = PushNotification(
  //         title: message.notification!.title ?? "",
  //         body: message.notification!.body ?? "", 
  //         dataTitle: message.data['title'] ?? "",
  //         dataBody: message.data['body'] ?? "",
  //       );


  //       setState(() {
  //         _notification = pushNotification;
  //         _totalNotifications++;
  //       });

  //       if (_notification!=null) {
  //         showSimpleNotification(
  //           Text(_notification.title),
  //           subtitle: Text(_notification.body ?? ""),
  //           background: AppColors.primaryColor.withAlpha(100),
  //           duration: Duration(seconds: 2)
  //         );
  //       }

  //     });
       
  //   }else{
  //     print("User has declined the permission");
  //   }
  // } 


  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  // }





  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: defaultPadding, 
        child: Column(
          children: [
      
            // -- ILLUSTRATION
            Image.asset(
              AppImages.welcome,
              width: 250.w,
              height: 250.h,
            ),
      
      
      
      
            // -- HEADING
            HeadingText(text: "Welcome to ShopEase", fontSize: 25.sp),
      
      
      
            // -- DESCRIPTION
            SubtitleText(
              text: "The place you are seeking for all your stuff",
              fontSize: 15.sp,
            ),



            const Spacer(),
      
      
            // -- BUTTON for get stareted
            CustomButton(
              bgColor: AppColors.primaryColor,
              title: "Get started",
              onTap: () {
                gotoPage(SignUpPage(), context);
              },
            ),


            const SizedBox(height: 10,),



            // already have an account button
            CustomOutlineButton(
              onTap: () {
                gotoPage(LoginPage(), context);
              },
              title: "Already have an account",
            )



      
      
      
      
      
      
          ],
        ),
      )
    );
  }
}