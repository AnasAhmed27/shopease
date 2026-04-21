import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/pages/home/home.dart';
import 'package:shopease/pages/product_detail/product_detail.dart';
import 'package:shopease/provider/app_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/card/product_card.dart';
import 'package:shopease/widgets/text/title.dart';

class EmptyCartPage extends StatelessWidget {
  EmptyCartPage({super.key});


  FireStoreService _fireStoreService = FireStoreService();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                LottieBuilder.asset(
                  height: 200.h,
                  AppLottie.emptyWishlist
                ),
                Text(
                  "Your cart is empty!",
                  style: TextStyle(color: AppColors.primaryColor, fontSize: 20.sp),
                ),
              ],
            ),
          ),



         20.verticalSpace,
      
      
      
      
          TitleText(text: "Worth Checking"),
          
          5.verticalSpace,
      
      
          // -- PRODUCTS STREAM
                StreamBuilder<List<ProductModel>>(
                  stream: _fireStoreService.getPopularProducts(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const ProductLoading();
                    } else {
                      // Fetch favorite products
                      return StreamBuilder<List<ProductModel>>(
                        stream: _fireStoreService.getFavoriteProducts(),
                        builder: (context, favSnapshot) {
                          if (!favSnapshot.hasData) {
      
                            return const ProductLoading();
      
                            
                          }
      
                          else if(snapshot.connectionState ==ConnectionState.waiting){
      
                            return const ProductLoading();
                          } 
                          
                          
                          else {
                            // Create a map of favorite product IDs for efficient lookup
                            final Set<String> favoriteIds = Set.from(favSnapshot.data!.map((product) => product.id));
                            return GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.55.h),
                              itemCount: snapshot.data!.length,
                              shrinkWrap:true, // Add this line to enable scrolling within the GridView
                              itemBuilder: (context, index) {
      
                                ProductModel product = ProductModel(
                                  id: snapshot.data![index].id, 
                                  name: snapshot.data![index].name, 
                                  imageUrl: snapshot.data![index].imageUrl, 
                                  description: snapshot.data![index].description, 
                                  status: snapshot.data![index].status, 
                                  price: snapshot.data![index].price, 
                                  stock: snapshot.data![index].stock,
                                  rating: snapshot.data![index].rating
                                );
      
      
                                
      
                                // Check if the product ID exists in the favorite list
                                bool isFav = favoriteIds.contains(product.id);
      
                                
      
                                return Consumer<AppChangeNotifier>(
                                  builder: (context, provalue, child) => Hero(
                                    tag: "home-tag-${product.id}",
                                    child: ProductCard(
                                      product: product,
                                      isFav: isFav,
                                      addToFav: () {
                                        _fireStoreService.addToFavourites(product.id, context).then((value) {
                                          provalue.toggleFavourite(product.id);
                                        });
                                      },
                                      onTap: () {
                                        gotoPage( 
                                          ProductDetailPage(
                                            product: product,
                                            heroTag: "home-tag-${product.id}",
                                          ),
                                          context
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                        },
                      );
                    }
                  },
                ),
      
      
      
        ],
      ),
    );
  }
}
