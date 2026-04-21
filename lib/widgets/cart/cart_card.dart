

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/provider/cart_provider.dart';
import 'package:shopease/widgets/text/heading.dart';
import 'package:shopease/widgets/text/subtitle.dart';

class CartItemWidget extends StatefulWidget {
  ProductModel product;
  VoidCallback onRemove;
  CartItemWidget({
    super.key,
    required this.product,
    required this.onRemove

  });

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {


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
      height: 120.h,
      child: Card(
        elevation: 0.2,
        color: Theme.of(context).cardColor,
        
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
                    padding: const EdgeInsets.all(16.0).r,
                    child: Image.network(
                      widget.product.imageUrl,
                      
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(widget.product.name, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp), overflow: TextOverflow.ellipsis,)),
                        IconButton(
                          onPressed: widget.onRemove,
                          icon: Icon(FluentIcons.delete_16_regular, size: 20.sp,),
                        )
                      ],
                    ),

                    Row(
                      children: [
                        HeadingText(text: "Stock: ", fontSize: 14.sp),
                        SubtitleText(text: "In Stock (${widget.product.stock})", fontSize: 14.sp)

                      ],
                    ),
                
                
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                
                        Text("\$${widget.product.price}", style: TextStyle(color: AppColors.primaryColor, fontSize: 18.sp, fontWeight: FontWeight.w600),),
                        Consumer<CartNotifier>(
                          builder:(context, value, child) =>  QuantityCounter(
                            qty: qty,
                            increment: () {
                              setState(() {
                                if ( qty<  widget.product.stock.toInt()) {
                                  qty++;
                                }
                              });
                              value.updateQty(widget.product, qty);
                            },
                            decrement: () {
                              setState(() {
                                if (qty>1) {
                                  qty--;
                                }
                              });
                              value.updateQty(widget.product, qty);
                            },
                          ),
                        )
                
                      ],
                    )
                    
                  ],
                ),
              ),
            )
      
      
      
      
          ],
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