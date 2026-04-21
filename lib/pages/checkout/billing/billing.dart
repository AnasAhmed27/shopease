
// ignore:must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BillingInfo extends StatelessWidget {

  int subTotal, shippingFee, totallPrice, taxCharges;


  BillingInfo({
    super.key,
    required this.shippingFee,
    required this.subTotal,
    required this.totallPrice,
    required this.taxCharges
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0).r,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Subtotal"),
              Text("\$$subTotal")
            ],
          ),
    
          5.verticalSpace,
    
          
    
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Tax charges"),
              Text("\$$taxCharges")
            ],
          ),
          5.verticalSpace,


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Shipping fee"),
              Text("\$$shippingFee")
            ],
          ),
    
          5.verticalSpace,
    
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Order Total", style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),),
              Text("\$$totallPrice", style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),)
            ],
          ),
        ],
      ),
    );
  }
}
