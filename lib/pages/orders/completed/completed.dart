import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/order_model.dart';
import 'package:shopease/pages/orders/ongoing/ongoing.dart';
import 'package:shopease/pages/orders/order_tracking/order_tracking_page.dart';
import 'package:shopease/utils/helper_functions.dart';

class CompletedOrdersPage extends StatelessWidget {
  CompletedOrdersPage({super.key});
  

  FireStoreService _fireStoreService = FireStoreService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: defaultPadding,
        child: StreamBuilder(
          stream: _fireStoreService.getAllDeliveredOrders(),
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
                  Text("No completed orders found", style: TextStyle(color: AppColors.primaryColor, fontSize: 20.sp),)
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
                    orderId: order.id, 
                    orderDate: order.orderDate, 
                    shippingDate: order.shippingDate, 
                    status: order.status, 
                    onTap: (){
                      gotoPage(
                        TrackOrderPage(order: order),
                        context
                      );
                    }
                  );
                },
              );
        
              
            }
          },
        ),
      ),
    );
  }
}