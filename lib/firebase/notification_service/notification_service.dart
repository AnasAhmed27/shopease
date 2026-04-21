import 'dart:io';
import 'dart:math';

import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService{
  FirebaseMessaging _messaging = FirebaseMessaging.instance; 
  FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  


  // -METHOD FOR PERMISSION REQUEST
  void requestNotificationPersmission()async{

    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true
    );



    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("User granted permission");
    }
    else if(settings.authorizationStatus == AuthorizationStatus.provisional){
      print("User granted provisional permission");
    }
    else{
      AppSettings.openAppSettings();
      print("User permission denied");
    }
  }

   
  void initLocalNotifications(BuildContext context, RemoteMessage message)async{
    var androidInitializationSettings = AndroidInitializationSettings("@mipmap/ic_launcher");

    var initializationSettings = InitializationSettings(
      android: androidInitializationSettings
    );


    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (payload) {
        showNotification(message);
        
      },
    );
  }





  Future<void> showNotification(RemoteMessage message)async{

    AndroidNotificationChannel channel = AndroidNotificationChannel(
      Random.secure().nextInt(100000).toString(),
      "High importance Notification",
      importance: Importance.max
    );



    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: "Your channel description",
      importance: Importance.max,
      priority: Priority.max,
      ticker: "ticker"
    );


    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails
    );


    Future.delayed(
      Duration.zero,
      (){
        _flutterLocalNotificationsPlugin.show(
          0, 
          message.notification!.title, 
          message.notification!.body, 
          notificationDetails
          
        );
      }
    );

  }



void firebaseInit(BuildContext context) {
    FirebaseMessaging.onMessage.listen((message) {

      if (Platform.isAndroid) {
        initLocalNotifications(context, message);
        showNotification(message);



        print(message.notification!.title);
      print(message.notification!.body);
      }
    });
  } 


  // -- METHOD FOR GETTING THE DEVICE TOKEN
  // Future<String> getDeviceToken()async{
  //   String? token = await _messaging.getToken();
  //   return token!;
  // }

 
  // -- METHOD FOR CHECKING IF THE DEVICE TOKEN IS REFRESHED
  void isTokenRefresh()async{
    _messaging.onTokenRefresh.listen((event) {
      event.toString();
      print("refresh");
    });
  }
}