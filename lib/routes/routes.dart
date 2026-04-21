import 'package:flutter/material.dart';
import 'package:shopease/pages/auth/login.dart';
import 'package:shopease/pages/splash.dart';

final Map<String ,WidgetBuilder> appRoutes = {
  '/' :(context) => SplashScreen(),
  '/login':(context) => LoginPage()
};