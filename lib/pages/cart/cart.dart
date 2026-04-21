import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/pages/cart/empty_cart.dart';
import 'package:shopease/pages/checkout/checkout_page.dart';
import 'package:shopease/provider/cart_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/cart/cart_card.dart';
import 'package:shopease/widgets/cart/cart_checkout.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        actions: 
        Provider.of<CartNotifier>(context, listen:true).cartList.isNotEmpty?
        
        [
          IconButton(
            onPressed: (){
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("Empty Cart"),
                    content: Text("Do you want to empty your cart?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Provider.of<CartNotifier>(context, listen: false).emptyCart();
                          Navigator.pop(context);
                        },
                        child: Text("Yes"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("No"),
                      )
                    ],
                    
                  );
                },
              );
            }, 
            icon: Icon(FluentIcons.shopping_bag_dismiss_20_regular)
          )
        ]
        
        
        :null
      ),


      body: Padding(
        padding: defaultPadding,
        child: Consumer<CartNotifier>(
          builder:(context, provalue, child){

            if (provalue.cartList.isEmpty) {
              return EmptyCartPage();
            } else {
             return  ListView.builder(
            shrinkWrap: true,
            itemCount: provalue.cartList.length,
            itemBuilder: (context, index) {
              return CartItemWidget(
                onRemove: () {
                  provalue.removeFromCart( provalue.cartList[index] );
                },

                
                product: provalue.cartList[index],
              );
            },
          );
            }
          } 
        ),
      ),



      bottomNavigationBar: Consumer<CartNotifier>(
        builder: (context, value, child) {
          return value.cartList.isNotEmpty
          
          ? AddToCartBar(
          title: "Checkout",
          bgColor: AppColors.primaryColor,
          totalPrice: value.subTotalPrice(), 
          onTap: (){
            gotoPage(CheckoutPage(cartProductList: value.cartList,), context);
          }, 
        )

        : const SizedBox();

        
        }
      ),
    );
  }
}