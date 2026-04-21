import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
// import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/firebase/notification_service/notification_service.dart';
import 'package:shopease/pages/cart/cart.dart';
import 'package:shopease/pages/categories/categories.dart';
import 'package:shopease/pages/home/home.dart';
import 'package:shopease/pages/profile/profile.dart';

class ScreenNavigation extends StatefulWidget {
  const ScreenNavigation({super.key});

  @override
  State<ScreenNavigation> createState() => _ScreenNavigationState();
}

class _ScreenNavigationState extends State<ScreenNavigation> {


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

    //   print("Device Token: $value");
    // });
  }



  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,

      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      screens: screens,
      items: items,
      stateManagement: true,
      navBarStyle: NavBarStyle.simple,
      // popAllScreensOnTapOfSelectedTab: true,
      // screenTransitionAnimation: const ScreenTransitionAnimation(
      //   animateTabTransition: true,
      //   curve: Curves.decelerate
      // ),
      

      
    );
  }
}


List<PersistentBottomNavBarItem> items = [
  PersistentBottomNavBarItem(
    icon: const Icon(FluentIcons.home_16_regular),
    title: ("Home"),
    activeColorPrimary: AppColors.primaryColor,
    inactiveColorPrimary: Colors.grey,
  ),
  PersistentBottomNavBarItem(
    icon: const Icon(FluentIcons.collections_16_regular),
    title: ("Categories"),
    activeColorPrimary: AppColors.primaryColor,
    inactiveColorPrimary: Colors.grey,
  ),
  PersistentBottomNavBarItem(
    icon: const Icon(FluentIcons.cart_16_regular),
    title: ("Cart"),
    activeColorPrimary: AppColors.primaryColor,
    inactiveColorPrimary: Colors.grey,
  ),
  PersistentBottomNavBarItem(
    icon: const Icon(FluentIcons.person_16_regular),
    title: ("Profile"),
    activeColorPrimary: AppColors.primaryColor,
    inactiveColorPrimary: Colors.grey,
  ),

];



List<Widget> screens = [
  HomePage(),
  CategoriesPage(),
  const CartPage(),
  ProfilePage()
];