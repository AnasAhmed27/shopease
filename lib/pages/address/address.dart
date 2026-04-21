import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/lottie.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/pages/address/add_address.dart';
import 'package:shopease/pages/address/edit_address.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';

class AddressPage extends StatelessWidget {
  AddressPage({super.key});

  bool isSelected  = true;
  final FireStoreService _fireStoreService = FireStoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(
        title: const Text("My Address"),
      ),



      body: Padding(
        padding:defaultPadding,
        child: StreamBuilder(
          stream: _fireStoreService.getDeliveryAddressList(),

          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if(snapshot.data!.isEmpty){
              return Column(
                        children: [
                          LottieBuilder.asset(AppLottie.emptyWishlist),
                          Text(
                            "No addresses found!",
                            style: TextStyle(
                                color: AppColors.primaryColor, fontSize: 20.sp),
                          )
                        ],
                      );


            }
            
            
            
            else {

              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  var id = snapshot.data![index].id;
                  var label = snapshot.data![index].label;
                  var name = snapshot.data![index].name;
                  var address = snapshot.data![index].address;
                  var phone = snapshot.data![index].phone;
                  var isSelected = snapshot.data![index].isDefault;
                  

                  return AddressCard(
                    label: label, 
                    name: name, 
                    address: address, 
                    isSelected: isSelected,
                    onEdit: (){
                      gotoPage(
                        EditAddressPage(id: id,name: name, phone: phone, address: address, label: label,),
                        context
                      );
                    }, 

                    onTap: (){
                      _fireStoreService.setDefaultAddress(id);

                    },

                    onLongPress: () {
                      showDialog(
                        context: context, 
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Delete address"),
                            content: const Text("Do you want to delete this address?"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                }, 
                                child: const Text("No")
                              ),


                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  _fireStoreService.deleteDeliveryAddress(id);
                                }, 
                                child: const Text("Yes")
                              )
                            ],
                          );
                        },
                      );
                    },
                  );
                    
                },
              );
              
            }
          },
        )
      ),

      bottomNavigationBar: Padding(
        padding: defaultPadding,
        child: CustomButton(
          title: "Add new address", 
          bgColor: AppColors.primaryColor, 
          onTap: (){
            gotoPage(AddAddressPage(), context);
          }
        ),
      ),




    );
  }
}

class AddressCard extends StatelessWidget {
  String label;
  String name;
  String address;
  bool isSelected;
  VoidCallback onTap;
  VoidCallback onEdit;
  VoidCallback onLongPress;

  AddressCard({
    super.key,
    required this.label,
    required this.name,
    required this.address,
    this.isSelected = false,
    required this.onEdit,
    required this.onTap,
    required this.onLongPress
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide( color: isSelected? AppColors.primaryColor : Colors.transparent, width: 1.5)
        ),
        color: Theme.of(context).cardColor,

        child: Column(
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey.shade200,
                radius: 20,
                child: Icon(labelIcon(label), color: AppColors.primaryColor,),
              ),
                    
              title: Text(label),
              trailing: GestureDetector(
      
      
      
                onTap: onEdit,
                child: const Text("Edit"),
              )
             
            ),
            ListTile(
              title: Text(name),
              subtitle: Text(address, style: const TextStyle(color: Colors.grey),),
            )
          ],
        ),
      ),
    );
  }


  IconData labelIcon(String label){

    if (label=="Home") {
      return FluentIcons.home_16_regular;
    }

    else if(label=="Office"){
      return FluentIcons.laptop_16_regular;

    }

    else{
      return FluentIcons.my_location_16_regular;
    }

  }
}