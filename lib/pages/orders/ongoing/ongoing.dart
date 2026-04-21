import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/order_model.dart';
import 'package:shopease/pages/orders/order_tracking/order_tracking_page.dart';
import 'package:shopease/utils/helper_functions.dart';

class OngoingOrdersPage extends StatelessWidget {
  OngoingOrdersPage({super.key});

  FireStoreService _fireStoreService =FireStoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: defaultPadding,        
          child: StreamBuilder(
            stream: _fireStoreService.getAllOngoingOrders(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              } 
              else if(snapshot.data!.isEmpty){
                return Column(
                children: [
                  LottieBuilder.asset(AppLottie.emptyWishlist),
                  Text("No Ongoing orders found", style: TextStyle(color: AppColors.primaryColor, fontSize: 20.sp),)
                ],
              );

              }
              
              
              else {
                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {

                    OrderModel order = OrderModel(
                    id: snapshot.data![index].id, 
                    products: snapshot.data![index].products, 
                    paymentType: snapshot.data![index].paymentType, 
                    status: snapshot.data![index].status, 
                    totalPrice: snapshot.data![index].totalPrice, 
                    shippingAddress: snapshot.data![index].shippingAddress, 
                    orderDate: snapshot.data![index].orderDate, 
                    orderDateTimestamp: snapshot.data![index].orderDateTimestamp, 
                    shippingDate: snapshot.data![index].shippingDate
                  );




                    return OrderCard(
                      orderId:snapshot.data![index].id ,
                      orderDate: snapshot.data![index].orderDate,
                      shippingDate: snapshot.data![index].shippingDate,
                      status: snapshot.data![index].status,
                      onTap: () {
                        gotoPage(
                          TrackOrderPage(
                           order: order,

                          ), 
                          transition: PageTransitionType.rightToLeft,
                          context
                        );
                      },
                    );
                  },
                );
              }
            },
          )
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  String orderId;
  String orderDate;
  String shippingDate;
  String status;
  VoidCallback onTap;
  OrderCard({
    required this.orderId,
    required this.orderDate,
    required this.shippingDate,
    required this.status,
    required this.onTap,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        height: 110.h,
        child: Card(
          color: Theme.of(context).cardColor,
          elevation: 0.4,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // -- ORDER STATUS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(FluentIcons.box_16_regular),
                        5.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // -- status
                            Text(status, style: TextStyle(color: AppColors.primaryColor, fontSize: 14.sp, fontWeight: FontWeight.w500),),
                        
                            // -- order date
                            Text(orderDate, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),)
                          ],
                        ),
                      ],
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, size: 14.sp,)
                  ],
                ),
      
      
            
            
                // -- ID AND DATE
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   
                   children: [
                    // -- ID
                    Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(FluentIcons.tag_16_regular),
                    5.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // -- status
                        Text("Order", style: TextStyle(color: Colors.grey, fontSize: 13.sp, ),),
                    
                        // -- order date
                        Text("[$orderId]", style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600),overflow: TextOverflow.ellipsis,)
                      ],
                    ),
                  ],
                ),
      
                // -- SHIPPING DATE
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(FluentIcons.calendar_16_regular),
                    5.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // -- status
                        Text("Shipping date", style: TextStyle(color: Colors.grey, fontSize: 13.sp, ),),
                    
                        // -- order date
                        Text(shippingDate, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),)
                      ],
                    ),
                  ],
                ),
      
                   ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}