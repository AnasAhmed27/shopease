import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/category_model.dart';
import 'package:shopease/pages/categories/categorey_view.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/text/heading.dart';

class SearchSuggestions extends StatelessWidget {
  SearchSuggestions({super.key});

  final FireStoreService _fireStoreService = FireStoreService();

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(top: 20).r,
        child: StreamBuilder(
          stream: _fireStoreService.getCategories(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else {
              List<CategoryModel>? categoryData = snapshot.data;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeadingText(text: 'Discover more', fontSize: 20.sp),

                  // -- CHIPS FOR SUGGESTIONS
                  Wrap(
                      spacing: 8.w,
                      children: categoryData!.map((chip) {
                        return GestureDetector(
                          onTap: () {
                            gotoPage(
                                CategoryView(
                                    catId: chip.id, catName: chip.name),
                                context);
                          },
                          child: Chip(
                            label: Text(chip.name),
                            side: BorderSide.none,
                            color: MaterialStateColor.resolveWith((states) =>
                                Theme.of(context).chipTheme.backgroundColor
                                    as Color),
                          ),
                        );
                      }).toList())
                ],
              );
            }
          },
        ));
  }
}

class ChipData {
  String label;
  Color chipColor;

  ChipData({required this.label, this.chipColor = Colors.white});
}

List<ChipData> chips = [
  ChipData(label: "Smartphones"),
  ChipData(label: "Computers"),
  ChipData(label: "Fashion"),
  ChipData(label: "Home Appliances"),
];






// List<String> chipList = [
//   "Smartphones",
//   "Computers",
//   "Home Appliances",
//   "Fashion"

// ];