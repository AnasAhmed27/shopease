import 'package:card_swiper/card_swiper.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/images.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/category_model.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/pages/cart/cart.dart';
import 'package:shopease/pages/categories/categorey_view.dart';
import 'package:shopease/pages/categories/categories.dart';
import 'package:shopease/pages/product_detail/product_detail.dart';
import 'package:shopease/pages/search/search_page.dart';
import 'package:shopease/provider/app_provider.dart';
import 'package:shopease/provider/cart_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/category_button.dart';
import 'package:shopease/widgets/buttons/text_button.dart';
import 'package:shopease/widgets/card/carousel_card.dart';
import 'package:shopease/widgets/card/product_card.dart';
import 'package:shopease/widgets/shimmer/category_shimmer.dart';
import 'package:shopease/widgets/shimmer/product_shimmer.dart';
import 'package:shopease/widgets/text/title.dart';
import 'package:badges/badges.dart' as badges;
import 'package:shimmer/shimmer.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final FireStoreService _fireStoreService = FireStoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          AppImages.appLogoHorizontal,
          width: 120.w,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10).r,
            child: Consumer<CartNotifier>(
              builder: (context, value, child) => badges.Badge(
                position: badges.BadgePosition.topEnd(end: -2),
                showBadge: value.cartList.isNotEmpty ? true : false,
                badgeStyle:
                    badges.BadgeStyle(badgeColor: AppColors.secondaryColor),
                badgeContent: Text(
                  value.cartList.length.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                child: IconButton(
                  onPressed: () {
                    gotoPage(const CartPage(), context,
                        transition: PageTransitionType.rightToLeft);
                  },
                  icon: Icon(
                    FluentIcons.shopping_bag_16_regular,
                    size: 25.sp,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: defaultPadding,
          child: Column(
            children: [
              // -- SEARCH BAR
              TextField(
                onTap: () {
                  gotoPage(const SearchPage(), context);
                },
                readOnly: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(FluentIcons.search_16_regular,
                      color: Colors.grey.shade500),
                  hintText: "Search",
                ),
              ),
              10.verticalSpace,

              // -- CAROUSEL SLIDER
              StreamBuilder(
                stream: _fireStoreService.getPopularProducts(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return SizedBox(
                      height: 160.h,
                      child: Swiper(
                        curve: Curves.easeIn,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return CarouselCard(
                            imgUrl: snapshot.data![index].imageUrl,
                          );
                        },
                        autoplay: true,
                        indicatorLayout: PageIndicatorLayout.COLOR,
                        pagination: SwiperPagination(
                          alignment: Alignment.bottomCenter,
                          builder: DotSwiperPaginationBuilder(
                            color: Colors.white,
                            activeColor: Colors.teal.shade200,
                            size: 5,
                          ),
                        ),
                      ),
                    );
                  } else {
                    return Shimmer.fromColors(
                        baseColor: Colors.grey.shade100,
                        highlightColor: Colors.grey.shade300,
                        child: SizedBox(
                            height: 160.h,
                            width: double.infinity,
                            child: const Card()));
                  }
                },
              ),

              10.verticalSpace,
              // -- CATEGORIES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleText(
                    text: "All Categories",
                  ),
                  CustomTextButton(
                    text: "see more",
                    onTap: () {
                      gotoPage(CategoriesPage(), context,
                          transition: PageTransitionType.rightToLeft);
                    },
                  )
                ],
              ),
              StreamBuilder<List<CategoryModel>>(
                stream: _fireStoreService.getCategories(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const CategoryLoading();
                  } else {
                    return GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                      ),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        return CategoryButton(
                          icon: snapshot.data![index].icon,
                          name: snapshot.data![index].name,
                          onTap: () {
                            gotoPage(
                                CategoryView(
                                  catId: snapshot.data![index].id,
                                  catName: snapshot.data![index].name,
                                ),
                                context);
                          },
                        );
                      },
                    );
                  }
                },
              ),
              20.verticalSpace,
              // -- PRODUCTS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleText(text: "Popular Products"),
                  CustomTextButton(onTap: () {}, text: "See more")
                ],
              ),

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
                        } else if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const ProductLoading();
                        } else {
                          // Create a map of favorite product IDs for efficient lookup
                          final Set<String> favoriteIds = Set.from(
                              favSnapshot.data!.map((product) => product.id));
                          return GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.55.h),
                            itemCount: snapshot.data!.length,
                            shrinkWrap:
                                true, // Add this line to enable scrolling within the GridView
                            itemBuilder: (context, index) {
                              ProductModel product = ProductModel(
                                  id: snapshot.data![index].id,
                                  name: snapshot.data![index].name,
                                  imageUrl: snapshot.data![index].imageUrl,
                                  description:
                                      snapshot.data![index].description,
                                  status: snapshot.data![index].status,
                                  price: snapshot.data![index].price,
                                  stock: snapshot.data![index].stock,
                                  rating: snapshot.data![index].rating);

                              // Check if the product ID exists in the favorite list
                              bool isFav = favoriteIds.contains(product.id);

                              return Consumer<AppChangeNotifier>(
                                builder: (context, provalue, child) => Hero(
                                  tag: "home-tag-${product.id}",
                                  child: ProductCard(
                                    product: product,
                                    isFav: isFav,
                                    addToFav: () {
                                      _fireStoreService
                                          .addToFavourites(product.id, context)
                                          .then((value) {
                                        provalue.toggleFavourite(product.id);
                                      });
                                    },
                                    onTap: () {
                                      gotoPage(
                                          ProductDetailPage(
                                            product: product,
                                            heroTag: "home-tag-${product.id}",
                                          ),
                                          context);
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
        ),
      ),
    );
  }
}

class CategoryLoading extends StatelessWidget {
  const CategoryLoading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return const CategoryShimmer();
      },
    );
  }
}

class ProductLoading extends StatelessWidget {
  const ProductLoading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: 0.55.h),
      itemCount: 6,
      shrinkWrap: true, // Add this line
      itemBuilder: (context, index) {
        return const ProductShimmerCard();
      },
    );
  }
}
