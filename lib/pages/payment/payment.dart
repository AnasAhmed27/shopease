import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/images.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/widgets/text/heading.dart';

class PaymentMethodWidget extends StatelessWidget {
  Future<void> initPaymentSheet;
  final Function(String) onSelect;

  PaymentMethodWidget(
      {super.key, required this.onSelect, required this.initPaymentSheet});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12).r,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              HeadingText(text: "Payment Method", fontSize: 16.sp),
              GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                        showDragHandle: true,
                        context: context,
                        builder: (context) {
                          return Padding(
                            padding: defaultPadding,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: Image.asset(AppImages.onlinePayment,
                                      width: 35.w, height: 35.h),
                                  title: const Text("Online payment"),
                                  trailing: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 20.sp,
                                  ),
                                  onTap: () async {
                                    Navigator.pop(context);
                                    await initPaymentSheet;
                                    try {
                                      await Stripe.instance
                                          .presentPaymentSheet();
                                    } catch (e) {
                                      print(e.toString());
                                    }
                                  },
                                ),
                                ListTile(
                                  leading: Image.asset(AppImages.cod,
                                      width: 35.w, height: 35.h),
                                  title: const Text("Cash on Delivery"),
                                  trailing: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 20.sp,
                                  ),
                                  onTap: () {
                                    onSelect("Cash on Delivery");
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          );
                        });
                  },
                  child: Text(
                    "Change",
                    style: TextStyle(color: AppColors.primaryColor),
                  ))
            ],
          ),
        ],
      ),
    );
  }
}
