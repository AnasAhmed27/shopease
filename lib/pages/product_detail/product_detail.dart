import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/provider/cart_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/cart/cart_card.dart';
import 'package:shopease/widgets/cart/cart_checkout.dart';
import 'package:shopease/widgets/rating/rating_widget.dart';
import 'package:shopease/widgets/text/heading.dart';
import 'package:shopease/widgets/text/subtitle.dart';
import 'package:toastification/toastification.dart';
import 'package:transparent_image/transparent_image.dart';

class ProductDetailPage extends StatefulWidget {
  ProductModel product;
  String heroTag;

  ProductDetailPage(
      {super.key,
      required this.product,
      this.heroTag = ""
    });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {

  int qty = 1;


  @override
  Widget build(BuildContext context) {



    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // -- PICTURE
            Hero(
              tag:  widget.heroTag,
              child: SizedBox(
                height: 250.h,
                width: double.infinity,
                child: Card(
                    elevation: 0,
                    color: Theme.of(context).canvasColor,
                    child: Padding(
                      padding: const EdgeInsets.all(15).r,
                      child: FadeInImage.memoryNetwork(
                        placeholder: kTransparentImage,
                        image: widget.product.imageUrl,
                      ),
                    )),
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.all(16).r,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // -- PRODUCT TITLE AND QUANTITY
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // title
                      SizedBox(
                        width: 200.w,
                        child: Text(
                          widget.product.name,
                          style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w600),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
        
                      // quantity
                      Consumer<CartNotifier>(
                        builder: (context, cart, _) => QuantityCounter(
                          qty: qty,
                          increment: () {
                            setState(() {
                              if (qty<  widget.product.stock) {
                                qty++;
                              }
                            });
                           
                          },
                          decrement: () {
                            setState(() {
                              if (qty>1) {
                                qty--;
                              }
                            });
                          },
                        ),
                      )

                    ],
                  ),
        
                  // -- RATING
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      RatingStars(rating: widget.product.rating),
                      3.horizontalSpace,
                      SubtitleText(
                        text:  "(${widget.product.rating.toString()})",
                        fontSize: 14.sp,
                      )
                    ],
                  ),

                  10.verticalSpace,
        
                  // -- COLOR

                  Row(
                    children: [
                      // -- DESCRIPTION
                      HeadingText(text: "Stock: ", fontSize: 18.sp),
                      SubtitleText(
                        text: widget.product.stock<1 ? "Out of Stock" : "In Stock(${widget.product.stock})",
                        fontSize: 14.sp,
                        textAlign: TextAlign.justify,
                      )
                    ],
                  ),

                  10.verticalSpace,



        
                  // -- DESCRIPTION
                  HeadingText(text: "Description", fontSize: 18.sp),
                  SubtitleText(text: widget.product.description, fontSize: 14.sp,textAlign: TextAlign.justify, )
                ],
              ),
            )
          ],
        ),
      ),




      bottomNavigationBar: Consumer<CartNotifier>(
        builder: (context, value, child) =>  AddToCartBar(
          title: "Add to cart",
          bgColor: value.cartList.contains(widget.product.id) ? AppColors.primaryColor.withAlpha(50) : AppColors.primaryColor,
          totalPrice: widget.product.price * qty,
          onTap: () {

            

            if (value.cartList.contains(widget.product.copyWith(qty: qty))) {

              displayMessage("Product already exist in your cart", context);
            } else {
              
              value.addToCart(widget.product.copyWith(qty: qty));
              displayMessage("Product added to your cart",context);
            }
            
          },
        ),
      ),







    );

  }
}
