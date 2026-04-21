

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/models/product_model.dart';

class CheckOutCard extends StatefulWidget {
  ProductModel product;
  VoidCallback onRemove;
  CheckOutCard({
    super.key,
    required this.product,
    required this.onRemove

  });

  @override
  State<CheckOutCard> createState() => _CheckOutCardState();
}

class _CheckOutCardState extends State<CheckOutCard> {


  int qty = 1;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    qty = widget.product.qty?? 1;
  }


   
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: Card(
        elevation: 0.2,
        color: Theme.of(context).cardColor,
        child: Padding(
          padding: const EdgeInsets.all(4.0).r,
          child: Row(
            children: [
                
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: double.infinity,
                  child: Card(
                    elevation: 0,
                    color: Theme.of(context).canvasColor,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0).r,
                      child: Image.network(
                        widget.product.imageUrl
                        
                      ),
                    ),
                  ),
                ),
              ),
                
                
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10).r,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                  
                      SizedBox(child: Text(widget.product.name, style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16.sp), overflow: TextOverflow.ellipsis,)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text( "Price: \$${widget.product.price} ", style: TextStyle(color: AppColors.primaryColor, fontSize: 14.sp, fontWeight: FontWeight.w400),),
                          Text("Quantity: ${widget.product.qty}", style: TextStyle(color: AppColors.primaryColor),)
                        ],
                      ),
          
                  
                  
                      
                      
                    ],
                  ),
                ),
              )
                
                
                
                
            ],
          ),
        )
      ),
    );
  }
}

class QuantityCounter extends StatelessWidget {
  int qty;
  VoidCallback increment;
  VoidCallback decrement;

  QuantityCounter({
    super.key,
    required this.qty,
    required this.increment,
    required this.decrement
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
                    
        IconButton(
          onPressed: decrement,
          color: AppColors.primaryColor,
          
          icon: Icon(FluentIcons.subtract_square_24_filled, size: 25.sp,),
        ),
        Text(qty.toString(), style: TextStyle(color: AppColors.primaryColor, fontSize: 16.sp),),
                    
        IconButton(
          onPressed: increment,
          color: AppColors.primaryColor,
          icon: Icon(FluentIcons.add_square_24_filled, size:25.sp,),
        ), 
      ],
    );
  }
}