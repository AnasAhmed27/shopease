import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/pages/product_detail/product_detail.dart';
import 'package:shopease/pages/search/search_suggestions.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:toastification/toastification.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  _SearchPageState createState() => _SearchPageState();
}
class _SearchPageState extends State<SearchPage> {
  final FireStoreService _fireStoreService = FireStoreService();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search products"),
      ),
      body: Padding(
        padding: defaultPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchController,
              autofocus: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),

                prefixIcon: Icon(FluentIcons.search_16_regular, color: Colors.grey.shade500),
                hintText: "Search",
              ),
              onChanged: (value) {
                setState(() {}); // Trigger rebuild to update search results
              },
            ),

            10.verticalSpace,


          
            Expanded(
              child: StreamBuilder<List<ProductModel>>(
                stream: _fireStoreService.searchProducts(searchController.text),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return displayMessage(snapshot.error.toString(),  context);
                  } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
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

                        return ListTile(
                          onTap: () {
                            gotoPage(ProductDetailPage(product: product), context);
                          },
                          leading: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(FluentIcons.search_16_regular),
                              15.horizontalSpace,
                              Image.network(product.imageUrl, width: 40.w,)
                            ],
                          ),
                          title: Text(product.name),
                        );
                      },
                    );
                  } else {
                    return SearchSuggestions();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}