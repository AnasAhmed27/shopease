import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/images.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:transparent_image/transparent_image.dart';

class CarouselCard extends StatelessWidget {
  String imgUrl;
  CarouselCard({
    required this.imgUrl,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      
      child: Container(
        padding: defaultPadding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(AppImages.carouselBg),
            fit: BoxFit.fill
          )
        ),
        child: Row(
          children: [
        
            Expanded(
              flex: 2,
              child: FadeInImage.memoryNetwork(
                placeholder: kTransparentImage, 
                image: imgUrl
              ),
            ),
            20.horizontalSpace,
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Special deal for 2024",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold
                    ),
                    maxLines: 2,
                  ),
        
        
                  ElevatedButton(
                    onPressed: () {
                      
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    ),
                    child: Text("Shop now", style: TextStyle(fontSize: 12.sp),),
                  )
        
                ],
              ),
            )
        
          ],
        ),
      ),
    );
  }
}