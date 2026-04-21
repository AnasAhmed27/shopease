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

class EditAddressPage extends StatefulWidget {

  String id, label ,name,phone,address;



  EditAddressPage({super.key, required this.id,required this.label ,required this.name, required this.phone, required this.address});

  @override
  State<EditAddressPage> createState() => _EditAddressPageState();
}

class _EditAddressPageState extends State<EditAddressPage> {
  final FireStoreService _fireStoreService = FireStoreService();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

  TextEditingController addressController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController.text = widget.name;
    phoneController.text = widget.phone;
    addressController.text = widget.address;
  }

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
            child: Column(
            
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
                        .updateDeliveryAddress(
                          widget.id,
                          provalue.getSeletedVal, 
                          nameController.text , 
                          phoneController.text, 
                          addressController.text,
                          
                        )
                        .then((value){
            
                          provalue.setLoading(false);
                          displayMessage("Address updated", context);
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
            ),
          ),
        ),
      ),
    );
  }
}