import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/pages/home/home.dart';
import 'package:shopease/pages/product_detail/product_detail.dart';
import 'package:shopease/provider/app_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/card/product_card.dart';
import 'package:lottie/lottie.dart';

class WishListPage extends StatelessWidget {
  WishListPage({super.key});


  final FireStoreService _fireStoreService = FireStoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("My Wishlist"),
      ),


      body: Padding(
        padding: defaultPadding,
        child: StreamBuilder<List<ProductModel>>(
                stream: _fireStoreService.getFavoriteProducts(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const ProductLoading();
                  } else {
        
                    if (snapshot.data!.isNotEmpty) {

                      return GridView.builder(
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
                                rating: snapshot.data![index].rating,
                                stock: snapshot.data![index].stock
                          );
        
        
        
        
                          return Consumer<AppChangeNotifier>(
                            builder:(context, provalue, child) =>  Hero(
                              tag: "wish-tag-${product.id}",
                              child: ProductCard(
                                product: product,
                                isFav: true,
                                addToFav: (){
                                  
                                  _fireStoreService
                                  .addToFavourites(product.id, context)
                                  .then((value){
                                      
                                    
                                  });
                                },
                                      
                                onTap: () {
                                  gotoPage(
                                    ProductDetailPage(
                                      product: product,
                                      heroTag: "wish-tag-${product.id}",
                                    ), 
                                    context
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                      
                    } else {
                      return Column(
                        children: [
                          Column(
                            children: [
                              Lottie.asset(AppLottie.emptyWishlist, width: double.infinity, height:  300.h),
                              15.verticalSpace,
                              Text("Empty Wishlist",style: TextStyle(fontSize: 20.sp, color: AppColors.primaryColor, fontWeight: FontWeight.w500),),
                            ],
                          ),

                          
                        ],
                      );
                      
                    }
                    
                  }
                },
        
              ),
      )
    );
  }
}