import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/models/address_model.dart';
import 'package:shopease/models/order_model.dart';
import 'package:shopease/models/product_model.dart';
import 'package:transparent_image/transparent_image.dart';

class TrackOrderPage extends StatelessWidget {

  OrderModel order;

  TrackOrderPage ({
    required this.order
  });



  int deliveryStatus(){

    switch (order.status) {
      case "processing":
        return 0;
      case "picking":
        return 1;  
      case "dispatched":
        return 2;
      case "delivered":
        return 4;
      default: return 0;
    }


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Order Track"),
      ),



      body: Padding(
        padding: defaultPadding,
        child: SingleChildScrollView(
          child: Column(
          
            children: [
              // -- ORDER TRACKING STEPPER
              EasyStepper(
                disableScroll: true,
                borderThickness: 3,
                enableStepTapping: false,
                stepRadius: 20,
                activeStep: deliveryStatus(),
                showLoadingAnimation: false,
                activeStepIconColor: AppColors.primaryColor,
                activeStepTextColor: AppColors.primaryColor,
                activeStepBorderType: BorderType.normal,
                activeStepBorderColor: AppColors.primaryColor,
          
          
                finishedStepBackgroundColor: AppColors.primaryColor,
                finishedStepIconColor: Colors.white,
                finishedStepTextColor: AppColors.primaryColor,
                
                
                steps: [
                  EasyStep(
                    icon: Icon(FluentIcons.recycle_20_regular),
                    activeIcon: Icon(FluentIcons.recycle_20_regular),
                    finishIcon: Icon(FluentIcons.recycle_20_regular),
                    title: "Processing"
                  ),
                  
                  
                  EasyStep(
                    icon: Icon(FluentIcons.box_16_regular),
                    activeIcon: Icon(FluentIcons.box_16_regular),
                    finishIcon: Icon(FluentIcons.box_16_regular),
                    title: "Picking"
                  ),
          
          
                  EasyStep(
                    icon: Icon(FluentIcons.vehicle_truck_cube_20_regular),
                    activeIcon: Icon(FluentIcons.vehicle_truck_cube_20_regular),
                    finishIcon: Icon(FluentIcons.vehicle_truck_cube_20_regular),
                    title: "Dispatched"
                  ),
          
                  EasyStep(
                    icon: Icon(FluentIcons.box_checkmark_20_regular),
                    activeIcon: Icon(FluentIcons.box_checkmark_20_regular),
                    finishIcon: Icon(FluentIcons.box_checkmark_20_regular),
                    title: "Delivered"
                  ),
          
          
                ],
              ),
          
          
          
              // -- ORDER DETAILS

              OrderDetailWidget(
                orderId: order.id, 
                status: order.status, 
                shippingDate: order.shippingDate, 
                shippingAddress: order.shippingAddress, 
                paymentMethod: order.paymentType
              ),
              
          
  
          
              // -- ORDERED PRODUCT LIST
              OrderedProductList(
                orderId: order.id,
                totalPrice: order.totalPrice.toString(),
                productList: order.products,

              )
              
              
            ],
          ),
        ),
      ),

    );
  }
}

class OrderedProductList extends StatelessWidget {
  String orderId;
  String totalPrice;
  List<ProductModel> productList;
  OrderedProductList({
    super.key,
    required this.orderId,
    required this.totalPrice,
    required this.productList
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      borderOnForeground: true,
      shape: RoundedRectangleBorder(
        
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          width: 1,
          color: Colors.grey
        )
      ),
              
      child: Padding(
        padding: defaultPadding,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(orderId, style: TextStyle(fontWeight: FontWeight.w600),),
              
                Row(
                   children: [
                    Text(  productList.length>1? "(${productList.length} Items)"  :  "(${productList.length} Item)"),
                    5.horizontalSpace,
                    Text("Rs.$totalPrice", style: TextStyle(fontWeight: FontWeight.w600),)
                   ],
                )
              ],
            ),
              
              
            10.verticalSpace,

            
              
            Container(decoration: DottedDecoration()),
              
              
            10.verticalSpace,
              
              
            ListView.builder(
              shrinkWrap: true,
              physics:    NeverScrollableScrollPhysics(),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  
                  leading: FadeInImage.memoryNetwork(
                    placeholder: kTransparentImage,
                    image: productList[index].imageUrl,

                  ),
                  title: Text(productList[index].name),
                  subtitle: Text("Rs.${productList[index].price.toString()}",style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.w500),),
                  
              
                );
              },
            )
          ],
        ),
      ),
    );
  }
}





class OrderDetailWidget extends StatelessWidget {
  String orderId, status, shippingDate, paymentMethod;
  AddressModel? shippingAddress;
  OrderDetailWidget({
    required this.orderId,
    required this.status,
    required this.shippingDate,
    required this.shippingAddress,
    required this.paymentMethod
  });

  @override
  Widget build(BuildContext context) {
    return Card(
                elevation: 0,
                color: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                borderOnForeground: true,
                shape: RoundedRectangleBorder(
                  
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    width: 1,
                    color: Colors.grey
                  )
                ),
          
          
                child: Padding(
                  padding: defaultPadding,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // -- ORDER ID
                          Text(orderId, style: TextStyle(fontWeight: FontWeight.w600),),
                  
                  
                          // -- ORDER STATUS
                          Container(
                            
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4).r,
                            decoration: BoxDecoration(
                              
                              borderRadius: BorderRadius.circular(15),
                              color: AppColors.secondaryColor.withOpacity(0.5)
                            ),
                            child: Row(
                              children: [
                                Text(status),
                                Icon(FluentIcons.box_multiple_arrow_left_20_regular)
                              ],
                            ),
                          )
                        ],
                      ),
          
          
                      10.verticalSpace,
          
          
          
          
          
                      Container(decoration: DottedDecoration()),
          
                      10.verticalSpace,
          
          
          
                      // -- DELIVERY ESTIMATE DATE
          
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Delivery Date", style: TextStyle(fontWeight: FontWeight.w600),),
                          Text(shippingDate)
                        ],
                      ),
          
          
                      10.verticalSpace,
          
                      Container(decoration: DottedDecoration()),
          
                      10.verticalSpace,
          
          
                      // -- DELIVERY ADDRESS
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(shippingAddress!.name,style: TextStyle(fontWeight: FontWeight.w500),),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
          
                            5.verticalSpace,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(FluentIcons.home_16_regular, size: 20.sp,),
                                5.horizontalSpace,
                                SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.6,
                                  child: Text(shippingAddress!.address,maxLines: 3,)
                                )
                              ],
                            ),
                            3.verticalSpace,
          
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(FluentIcons.call_16_regular,size: 20.sp),
                                5.horizontalSpace,
                                Text(shippingAddress!.phone)
                              ],
                            )
                          ],
                        ),
                      ),
          
                      10.verticalSpace,
          
          
          
                      Container(decoration: DottedDecoration()),
          
                      10.verticalSpace,
          
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Payment method", style: TextStyle(fontWeight: FontWeight.w600),),
                          Text(paymentMethod)
                        ],
                      )
                    ],
                  ),
          
          
          
                  
                ),
              );
  }
}





















// import 'package:another_stepper/another_stepper.dart';
// import 'package:fluentui_system_icons/fluentui_system_icons.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shopease/constants/colors.dart';
// import 'package:shopease/constants/padding_sizes.dart';
// import 'package:shopease/models/product_model.dart';
// import 'package:shopease/pages/address/address.dart';
// import 'package:shopease/widgets/cart/checkout_card.dart';

// import 'package:shopease/widgets/text/heading.dart';


// class TrackOrderPage extends StatelessWidget {
  


//   TrackOrderPage({super.key});

//   int _currentStep = 0;

//   ProductModel productModel = ProductModel(
//       id: "Order#12345",
//       name: "HP Omen",
//       imageUrl:"https://www.dotcom.com.pk/wp-content/uploads/2021/12/t-900_gamora-frontleft.png",
//       description: "",
//       status: "Pending",
//       price: 2,
//       rating: 1,
//       stock: 1);

//   // final List<StepperData> _statuses = [
//   //   StepperData(
//   //     title: StepperText('Order Confirmed'),
//   //     subtitle: Column()
//   //   )
//   // ];

//   List<StepperData> steps = [
//     StepperData(
//         iconWidget: Icon(FluentIcons.box_16_regular),
//         title: StepperText("Order Confirmed")),
//     StepperData(
//         iconWidget: Icon(FluentIcons.vehicle_truck_bag_20_regular),
//         title: StepperText("Order Confirmed")),
//     StepperData(
//         iconWidget: Icon(FluentIcons.box_checkmark_20_regular),
//         title: StepperText("Order Confirmed")),
//   ];

//   int _currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Order Track"),
//       ),
//       body: Padding(
//         padding: defaultPadding,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CheckOutCard(
//               product: productModel,
//               onRemove: () {},
//             ),

//             // Timeline.tileBuilder(

//             //   builder: TimelineTileBuilder(
//             //     itemCount: 3,
//             //     contentsBuilder: (context, index) {
//             //       return
//             //     },
//             //   ),
//             // )

//             // EnhanceStepper(
//             //   steps: [
//             //     EnhanceStep(
//             //       icon: Icon(Icons.done),
//             //       title: Text("1st Step"),
//             //       content: Text("content")
//             //     )
//             //   ],
//             // )

//             // Stepper(
//             //   currentStep: 1,

//             //   steps: [
//             //     Step(
//             //       title: Text("Step 1"),
//             //       content: Text("Content")
//             //     ),
//             //     Step(
//             //       title: Text("Step 1"),
//             //       content: Text("Content")
//             //     ),

//             //   ],

//             // ),

//             AnotherStepper(
//               activeBarColor: AppColors.primaryColor,
//               iconHeight: 50,
//               iconWidth: 50,
//               verticalGap: 25.h,
//               stepperList: [
//                 StepperData(
//                   iconWidget: CircleAvatar(
//                     radius: 60,
//                     child: Icon(FluentIcons.box_16_regular),
//                     backgroundColor: _currentIndex >= 0
//                         ? AppColors.primaryColor
//                         : Colors.grey,
//                   ),
//                   title: StepperText("Order Confirmed"),
//                   subtitle: StepperText('''
// Order#1234
// Date: 23/05/2024
//                   '''),
//                 ),


//                 StepperData(
//                   iconWidget: CircleAvatar(
//                     radius: 60,
//                     child: Icon(FluentIcons.vehicle_truck_bag_20_regular),
//                     backgroundColor: _currentIndex >= 1
//                         ? AppColors.primaryColor
//                         : Colors.grey,
//                   ),
//                   title: StepperText("Order Dispatched"),
//                   subtitle: StepperText('''
// Order#1234
// Date: 23/05/2024
//                   '''),
//                 ),


//                 StepperData(
//                   iconWidget: CircleAvatar(
//                     radius: 60,
//                     child: Icon(FluentIcons.box_checkmark_20_regular),
//                     backgroundColor: _currentIndex >= 2
//                         ? AppColors.primaryColor
//                         : Colors.grey,
//                   ),
//                   title: StepperText("Order Delivered",),
//                   subtitle:StepperText('''
// Order#1234
// Date: 23/05/2024
//                   '''),
//                 ),
//               ],
//               activeIndex: _currentIndex, // Ensure this variable is correctly set
//               stepperDirection: Axis.vertical,
//             ),


//             HeadingText(text: "Delivery Address", fontSize: 20.sp,),
//             AddressCard(
//               label: "Home", 
//               name: "Syed Ashir Ali", 
//               address: "H#65/10, Darband Bazar", 
//               onEdit: (){}, 
//               onTap: (){}, 
//               onLongPress: (){}
//             )


           
//           ],
//         ),
//       ),
//     );
//   }
// }
