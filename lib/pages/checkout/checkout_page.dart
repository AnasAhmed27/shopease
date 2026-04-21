import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart' hide Card;
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/images.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/address_model.dart';
import 'package:shopease/models/order_model.dart';
import 'package:shopease/models/product_model.dart';
import 'package:shopease/pages/checkout/billing/billing.dart';
import 'package:shopease/pages/checkout/order_placed.dart';
import 'package:shopease/pages/payment/payment_service.dart';
import 'package:shopease/pages/checkout/shipping/shipping.dart';
import 'package:shopease/provider/cart_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';
import 'package:shopease/widgets/cart/checkout_card.dart';
import 'package:toastification/toastification.dart';
import 'package:intl/intl.dart';


class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key, required this.cartProductList});

  final List<ProductModel> cartProductList;

  @override
  _CheckoutPageState createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {

  bool showAllProducts = false;
  final FireStoreService _fireStoreService = FireStoreService();
  AddressModel? currentAddress; // Add this line
  Stripe stripe = Stripe.instance;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
   


    Future<void> _fetchDefaultAddress() async {
    var addressSnapshot = await _fireStoreService.getDefaultAddress().first;
    if (addressSnapshot.isNotEmpty) {
      setState(() {
        currentAddress = addressSnapshot.first;
      });
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchDefaultAddress();
  }



  




  @override
  Widget build(BuildContext context) {

    Future placeOrder(String paymentType) async {

      // Get the default shipping address
      var addressSnapshot = await _fireStoreService.getDefaultAddress().first;
      if (addressSnapshot.isEmpty) {
        displayMessage("No default address found",  context);
      
      }
      var shippingAddress = addressSnapshot.first;

      


      // Create the OrderModel
      
var now = DateTime.now();
var orderDate = DateFormat('yyyy-MM-dd').format(now); // Format the current date
var shippingDate = DateFormat('yyyy-MM-dd').format(now.add(Duration(days: 5))); // Add 5 days

var orderDateTimestamp = Timestamp.fromDate(now);

var order = OrderModel(
  id: "Order#${DateTime.now().millisecondsSinceEpoch.toString().substring(6,12)}", // Updated ID format
  products: widget.cartProductList,
  paymentType: paymentType,
  status: "pending",
  totalPrice: Provider.of<CartNotifier>(context, listen: false).TotalPrice(),
  shippingAddress: shippingAddress,
  orderDate: orderDate, // Set the order date
  shippingDate: shippingDate, // Set the shipping date to 5 days later
  orderDateTimestamp: orderDateTimestamp
);

      await _fireStoreService.placeOrder(order);
    
  }




    Future initPaymentSheet() async {
    try {
      // 1. create payment intent on the server
      
      final data = await createPaymentIntent(
        name: "Ashir", 
        address: "metro star gate", 
        currency: "pkr", 
        amount: "${Provider.of<CartNotifier>(context, listen: false).TotalPrice() * 100}",
        

      );

   

      // 2. initialize the payment sheet
     await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          // Set to true for custom flow
          customFlow: false,
          // Main params
          merchantDisplayName: 'Flutter Stripe Store Demo',
          paymentIntentClientSecret: data['client_secret'],
          // Customer keys
          // customerEphemeralKeySecret: data['ephemeralKey'],
          customerId:data['id'],
          // Extra options
         
          style: ThemeMode.dark,
        ),
      );

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
      
    }
}





    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        title: const Text("Checkout"),
      ),
      body: Padding(
        padding: defaultPadding,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // -- CART PRODUCT LIST
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: showAllProducts
                    ? widget.cartProductList.length
                    : (widget.cartProductList.length > 3 ? 3 : widget.cartProductList.length),
                itemBuilder: (context, index) {
                  return CheckOutCard(
                    product: widget.cartProductList[index], 
                    onRemove: (){}
                  );
                },
              ),
              if (widget.cartProductList.length > 3 && !showAllProducts)
                TextButton(
                  onPressed: () {
                    setState(() {
                      showAllProducts = true;
                    });
                  },
                  child: const Text('See More'),
                ),


              10.verticalSpace,  



              // -- SUMMARY
              Consumer<CartNotifier>(
                builder:(context, value, child) =>  Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                      width:0.5
                    ),
                    borderRadius: BorderRadius.circular(8).r
                  ),
                  child: Column(
                    children: [


                      // -- BILLING INFORMATION
                      BillingInfo(
                        shippingFee: value.shippingFee(),
                        subTotal: value.subTotalPrice(),
                        taxCharges: value.taxCharges(),
                        totallPrice: value.TotalPrice(),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10).r,
                        child:  Container(decoration: DottedDecoration()),
                      ),
                      


                      // -- SHIPPING INFORMATION
                      ShippingAddress(
                        onSelect: (address) {
                          setState(() {
                            currentAddress = address;
                          });
                        },
                      )


                    ],
                  ),
                ),
              ),
              
            ],
          ),
        ),
      ),

      // -- PAY NOW BUTTON
      bottomNavigationBar: Padding(
        padding: defaultPadding,
        child: CustomButton(
          bgColor: AppColors.primaryColor, 
          title: "Pay Now (Rs ${Provider.of<CartNotifier>(context, listen: false).TotalPrice()})", 
          onTap: ()async{

            if (currentAddress==null) {
              displayMessage("Please select shipping address", context);
            }
            else{

            showModalBottomSheet(
                    showDragHandle: true,
                    context: context, 
                    builder: (context){
                      
                      return Padding(
                        padding: defaultPadding,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            // -- PAY ONLINE OPTION
                            ListTile(
                              leading: Image.asset(AppImages.onlinePayment, width: 35.w, height:  35.h),
                              title: const Text("Online payment"),
                              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp,),
                              onTap: () async{
                                Navigator.pop(context);
                                
                                await initPaymentSheet();
                                
                                try {
                                  await Stripe.instance.presentPaymentSheet();
                                  
                                  await placeOrder("Online payment");
                                  
                                  Provider.of<CartNotifier>(scaffoldKey.currentContext as BuildContext, listen: false).emptyCart();
                                  Navigator.of(scaffoldKey.currentContext as BuildContext, rootNavigator: true).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => OrderPlacedPage()), (route)=>false);                                
                                } catch (e) {
                                  ScaffoldMessenger.of(scaffoldKey.currentContext as BuildContext).showSnackBar(SnackBar(content: Text(e.toString())));
                                  
                                }

                         
                                
                              },
                            ),
                            
                            

                            // -- CASH ON DELIVERY OPTION
                            ListTile(
                              leading: Image.asset(AppImages.cod, width: 35.w, height:  35.h),
                              title: const Text("Cash on Delivery"),
                              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.sp,),
                              onTap: () async{
                                await placeOrder("Cash on delivery");
                                Provider.of<CartNotifier>(scaffoldKey.currentContext as BuildContext, listen: false).emptyCart();
                                Navigator.of(scaffoldKey.currentContext as BuildContext, rootNavigator: true).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => OrderPlacedPage()), (route)=>false);                                

                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      );
                    }
                  );

          }

         
          },
        ),
      ),
    );
  }

}




