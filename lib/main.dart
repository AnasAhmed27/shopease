import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:shopease/models/notification_model.dart';
import 'package:shopease/pages/navigation.dart';
import 'package:shopease/pages/welcome/splash.dart';
import 'package:shopease/pages/welcome/welcome.dart';
import 'package:shopease/provider/app_provider.dart';
import 'package:shopease/provider/cart_provider.dart';
import 'package:shopease/provider/theme_provider.dart';
import 'package:shopease/themes/dark_theme.dart';
import 'package:shopease/themes/light_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import flutter_screenutil
import 'package:firebase_core/firebase_core.dart';
import 'firebase/firebase_options.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// @pragma('vm:entry-point')
// Future _firebaseMessagingBackgroundHandler(RemoteMessage message)async{

//  await Firebase.initializeApp();
//  print("Handling bg messages: ${message.messageId}");
//  RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();

//  if (initialMessage!=null) {
//    PushNotification notification = PushNotification(
//     title: initialMessage.notification!.title ?? "", 
//     body: initialMessage.notification!.body ?? "",
//     dataTitle: initialMessage.data['title'] ?? "", 
//     dataBody: initialMessage.data['body']?? ""
//    );
//  } else {
   
//  }
// }

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  // await dotenv.load(fileName: ".env");
  // Stripe.publishableKey = dotenv.env['STRIPE_PUBLISH_KEY']!;
  // await Stripe.instance.applySettings();

await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp( ShopEase());
  
  // -- FORE HANDLOING THE MESSAGES IN TERMINATED STATE
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message)async{
  await Firebase.initializeApp();
  print(message.notification!.title);
}

class ShopEase extends StatefulWidget {
  ShopEase({super.key});

  @override
  State<ShopEase> createState() => _ShopEaseState();
}

class _ShopEaseState extends State<ShopEase> {
  // User? user;
  // final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;


  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();

  //   user = FirebaseAuth.instance.currentUser;
  //   _firebaseMessaging
  //   .getToken()
  //   .then((token){
  //     print("/////////////////${token}////////////////");
  //   });


  //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {

  //     // -- HANDLE INCOMING MESSAGES
  //     print("Received message: ${message.notification!.body}");

  //    });
  // }

  @override
  Widget build(BuildContext context) {
    // Initialize flutter_screenutil
    const ScreenUtilInit(
      designSize: Size(360, 640), // Provide your design size
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppChangeNotifier(),),
        ChangeNotifierProvider(create: (context) => CartNotifier(),),
        ChangeNotifierProvider(create: (context) => ThemeProvider(),)
      ],
      child: ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (context , child) {
        final themeProvider = Provider.of<ThemeProvider>(context);
        return  MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ShopEase',
        home: StreamBuilder(
                stream: FirebaseAuth.instance.authStateChanges(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return SplashScreen(page: const ScreenNavigation());
                  } else {
                    return SplashScreen(page: const WelcomePage());
                  }
                },
              ),
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeProvider.isDarkMode? ThemeMode.dark : ThemeMode.light
        );
      },
    )

    );
  }
}
