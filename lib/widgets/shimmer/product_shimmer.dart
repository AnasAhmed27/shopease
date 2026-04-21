

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';


class ProductShimmerCard extends StatelessWidget {
  const ProductShimmerCard({super.key});

  // Your existing code
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        color: Theme.of(context).cardColor,
        child: Column(
          children: [
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.only(top:5.0,  left: 5,  right: 5).r,
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    SizedBox(
                      height: 200.h,
                      width: double.infinity,
                      child: Shimmer.fromColors(
                        baseColor: Theme.of(context).cardColor,
                        highlightColor: Colors.grey.shade400,
                        
                        child: Card(
                          color: Theme.of(context).canvasColor,
                          elevation: 0,
                          
                        ),
                      ),
                    ),
                    
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8).r,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Shimmer.fromColors(
                      baseColor: Theme.of(context).cardColor,
                      highlightColor: Colors.grey.shade400,

                      child: SizedBox(
                        height: 20.h,
                        width: double.infinity,
                        child: Card(
                          color: Theme.of(context).canvasColor,
                        )
                      )
                    ),

                    Shimmer.fromColors(
                      baseColor: Theme.of(context).cardColor,
                      highlightColor: Colors.grey.shade400,

                      child: SizedBox(
                        height: 20.h,
                        width: double.infinity,
                        child: Card(
                          color: Theme.of(context).canvasColor,
                        )
                      )
                    ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Shimmer.fromColors(
                    //   baseColor: Colors.grey.shade200,
                    //   highlightColor: Colors.grey.shade300,
                    //   period: Duration(seconds:3000 ),

                    //   child: SizedBox(
                    //     height: 20.h,
                    //     width: double.infinity,
                    //     child: Card()
                    //   )
                    // ),


                    // 12.horizontalSpace,



                    // Shimmer.fromColors(
                    //   baseColor: Colors.grey.shade200,
                    //   highlightColor: Colors.grey.shade300,
                    //   period: Duration(seconds:3000 ),

                    //   child: SizedBox(
                    //     height: 20.h,
                    //     width: double.infinity,
                    //     child: Card()
                    //   )
                    // ),
                    
                    
                    
                    
                    //   ],
                    // )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
