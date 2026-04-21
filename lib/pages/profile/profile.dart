

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/auth_service/auth_service.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/main.dart';
import 'package:shopease/models/user_model.dart';
import 'package:shopease/pages/address/address.dart';
import 'package:shopease/pages/orders/order_page.dart';
import 'package:shopease/pages/profile/edit_profile.dart';
import 'package:shopease/pages/settings/settings.dart';
import 'package:shopease/pages/wishlist/wishlist_page.dart';
import 'package:shopease/provider/app_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/bottom_sheet/bottom_sheet.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final AuthService _authService = AuthService();
  final FireStoreService  _firestoreService = FireStoreService();

  @override
  Widget build(BuildContext context) {

    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();



List<ProfileTileModel> profileOptions = [
  ProfileTileModel(
    title: "My Account", 
    icon: FluentIcons.person_16_regular,
    onTap: () {

      gotoPage(MyAccount(), context);
      
    },
  ),
  ProfileTileModel(
    title: "My Order", 
    icon: FluentIcons.shopping_bag_16_regular,
    onTap: () {
      gotoPage(OrdersPage(), context);
    },
  ),
  ProfileTileModel(
    title: "My Address", 
    icon: FluentIcons.location_16_regular,
    onTap: () {
      gotoPage(AddressPage(), context);
    },
  ),

  ProfileTileModel(
    title: "Payment Method", 
    icon: FluentIcons.payment_16_regular,
    onTap: () {
      
    },
  ),
  ProfileTileModel(
    title: "My Wishlist", 
    icon: FluentIcons.heart_16_regular,
    onTap: () {
      gotoPage(WishListPage(), context);
    },
  ),
  ProfileTileModel(
    title: "Account Settings", 
    icon: FluentIcons.settings_16_regular,
    onTap: () {
      gotoPage(SettingsPage(), context);
    },
  ),
  ProfileTileModel(
    title: "Logout", 
    icon: FluentIcons.sign_out_20_regular,
    onTap: () {
      
      showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text("Sign out"),
                content: const Text("are you sure you want to sign out?"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("No"),
                  ),
                  TextButton(
                    onPressed: () async{
                      Navigator.pop(context);
                      await _authService.signout(context).then((value) {
                        removeAllAndGotoPage(ShopEase(), context);
                      });
                    },
                    child: const Text("Yes"),
                  )
                ],
              );
            },
          );







    },
  ),

];










    return Scaffold(
      key: scaffoldKey,

      appBar: AppBar(
        title: const Text("Profile"),
      ),

      body: StreamBuilder<UserModel>(
        stream: _firestoreService.getUserInfo(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(
              child: CircularProgressIndicator(),
            );
            
          } 
          else {
            var name = snapshot.data!.name;
            var firstName = snapshot.data!.firstName;
            var lastName = snapshot.data!.lastName;
            var email = snapshot.data!.email;
            var imgUrl = snapshot.data!.imageUrl;



            return Padding(
            padding: defaultPadding,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
              
                children: [
                  // -- TOP SECTION
                  Column(
                    children: [
              
                      // -- PROFILE PIC
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Consumer<AppChangeNotifier>(
                            builder: (context, value, child) =>Padding(
                                padding: const EdgeInsets.all(2.0),
                                child: CircularPercentIndicator(
                                  radius: 60.r,
                                  lineWidth:50.r,
                                  percent: value.uploadProgress,
                                  progressColor: AppColors.primaryColor,
                                  center:
                                   CircleAvatar(
                                    radius: 55.r,
                                    backgroundImage: 
                                    imgUrl!= null
                                      
                                      ? NetworkImage(imgUrl) as ImageProvider
                                      : value.image!=null 
                                      
                                         ? FileImage(value.image!.absolute)
                                         : null 
                                    ,
                                    child: value.image!=null || imgUrl !=null ? null :  Text(firstName[0], style: TextStyle(fontSize: 40.sp),),
                                  ),
                                ),
                              ),
                          
                          ),
                      
                          Positioned(
                            bottom: 10.r,
                            child: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  showDragHandle: true,
                                  enableDrag: true,
                                  context: context, 
                                  builder: (context) {
                                    return Consumer<AppChangeNotifier>(
                                      builder: (context, value, child) =>  SelectPhotoSheet(
                                        fromCamera: () {
                                          
                                          value.takePicture(scaffoldKey.currentContext as BuildContext);
                            
                                  
                                          
                                        },
                            
                                        fromGallery: () {
                                          
                                          value.pickImageFromGallery(scaffoldKey.currentContext as BuildContext);
                                        },
                                      ),
                                    );
                                  },
                                );
                            
                              },
                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: AppColors.primaryColor,
                                child: Center(child: Icon(FluentIcons.camera_16_regular, color: Colors.white,size: 20.r,)),
                              ),
                            ),
                          )
                          
                        ],
                      ),
              
                      5.verticalSpace,
              
                      // -- NAME
                      Text(
                        firstName.isEmpty && lastName.isEmpty? name : " $firstName $lastName ",
                        style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
                      )
                    ],
                  ),
          
                  20.verticalSpace,
              
              
              
                  // -- PROFILE TILES
                  ListView.separated(

                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: profileOptions.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        // iconColor: Theme.of(context).iconTheme.color,
                        // textColor: Theme.of(context).textTheme.bodyLarge!.color,
                        onTap: profileOptions[index].onTap,
                        splashColor: Colors.transparent,
                        leading: Icon(profileOptions[index].icon),
                        title: Text( profileOptions[index].title ),
                        trailing: Icon(Icons.arrow_forward_ios_rounded,size: 18.sp,color: Colors.grey.shade600,),
                      );
                    },
              
                    separatorBuilder: (context, index) {
                      return const Divider(
                        indent: 50,
                        endIndent: 20,
                      );
                    },
                  )
                  
              
              
              
              
                ],
              ),
            ),
          );
          }



          
        }
      ),
    );
  }
}






class ProfileTileModel{
  IconData icon;
  String title;
  VoidCallback onTap;

  ProfileTileModel({
    required this.title,
    required this.icon,
    required this.onTap
  });


  
}

