import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/provider/app_provider.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';
import 'package:shopease/widgets/textfield/custom_textfield.dart';
import 'package:toastification/toastification.dart';

class AddAddressPage extends StatelessWidget {
  AddAddressPage({super.key});

  final FireStoreService _fireStoreService = FireStoreService();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: const Text("My Address"),
      ),



      body: Padding(
        padding:defaultPadding,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: StreamBuilder(
              stream: _fireStoreService.getUserInfo(),
              builder: (context, snapshot) {

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else {

                  nameController.text = "${snapshot.data!.firstName} ${snapshot.data!.lastName}";
                  phoneController.text = snapshot.data!.phone;

                  
                
                return Column(
                
                  children: [
                
                    // -- LABEL SELECTION
                    Consumer<AppChangeNotifier>(
                      builder:(context, value, child) =>  DropdownButtonFormField(
                        
                        decoration: const InputDecoration(
                          prefixIcon: Icon(FluentIcons.tag_16_regular)
                        ),
                        value: value.getSeletedVal,
                        items: value.getOptions.map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text(e)
                          )
                        ).toList(),
                        onChanged: value.setValue
                      ),
                    ),
                
                    15.verticalSpace,
                
                
                
                    // -- CUSTOMER NAME FIELD
                    CustomTextField(
                      hintText: "Full name",
                      prefixIcon: FluentIcons.person_16_regular,
                      controller: nameController,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter full name";
                        }
                        return null;
                      },
                    ),
                
                    15.verticalSpace,
                
                    // -- PHONE NUMBER FIELD
                    CustomTextField(
                      hintText: "Phone number",
                      prefixIcon: FluentIcons.phone_16_regular,
                      controller: phoneController,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter phone";
                        }
                        return null;
                      },
                    ),
                
                    15.verticalSpace,
                
                    // -- STREET ADDRESS FIELD
                    CustomTextField(
                      controller: addressController,
                      maxLines: 4,
                      hintText: "Street address...",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter complete address";
                        }
                        return null;
                      },
                      
                    ),
                    15.verticalSpace,
                
                
                    // -- ADD ADDRESS BUTTON
                    Consumer<AppChangeNotifier>(
                      builder:(context, provalue, child) =>  CustomButton(
                        isLoading: provalue.isLoading,
                        title: "Add address", 
                        bgColor: AppColors.primaryColor, 
                        onTap: (){
                          
                          if (_formKey.currentState!.validate()) {
                            provalue.setLoading(true);
                            _fireStoreService
                            .addDeliveryAddress(
                              provalue.getSeletedVal, 
                              nameController.text , 
                              phoneController.text, 
                              addressController.text
                            )
                            .then((value){

                              provalue.setLoading(false);
                              displayMessage("Address added", context);
                              Navigator.pop(context);
                              

                            })
                            .catchError((error){

                              provalue.setLoading(false);
                              displayMessage("something went wrong", context);


                            });
                          }
                        }
                      ),
                    )
                
                
                  ],
                );
              }

              }
            ),
          ),
        ),
      ),
    );
  }
}