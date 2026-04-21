import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/firebase/firestore/firestore_service.dart';
import 'package:shopease/models/address_model.dart';
import 'package:shopease/pages/address/add_address.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';
import 'package:shopease/widgets/text/heading.dart';

class ShippingAddress extends StatefulWidget {
  final Function(AddressModel) onSelect;

  const ShippingAddress({super.key, required this.onSelect});

  @override
  _ShippingAddressState createState() => _ShippingAddressState();
}

class _ShippingAddressState extends State<ShippingAddress> {
  final FireStoreService _fireStoreService = FireStoreService();
  AddressModel? currentAddress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              HeadingText(text: "Shipping Address", fontSize: 16.sp),
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    showDragHandle: true,
                    context: context,
                    builder: (context) {
                      return StreamBuilder(
                        stream: _fireStoreService.getDeliveryAddressList(),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5).r,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  snapshot.data!.isEmpty
                                      ? Center(child: Text("Select shipping address"))
                                      : SizedBox(
                                          height: snapshot.data!.length * 90 < 200 ? snapshot.data!.length * 85 : 200,
                                          child: ListView.builder(
                                            itemCount: snapshot.data!.length,
                                            itemBuilder: (context, index) {
                                              AddressModel addressModel = AddressModel(
                                                id: snapshot.data![index].id,
                                                label: snapshot.data![index].label,
                                                name: snapshot.data![index].name,
                                                phone: snapshot.data![index].phone,
                                                address: snapshot.data![index].address,
                                                isDefault: snapshot.data![index].isDefault,
                                              );

                                              return Card(
                                                color: Theme.of(context).canvasColor,
                                                child: ListTile(
                                                  leading: const Icon(FluentIcons.location_16_regular),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(10),
                                                    side: addressModel.isDefault
                                                        ? BorderSide(
                                                            color: AppColors.primaryColor,
                                                            width: 2,
                                                          )
                                                        : BorderSide.none,
                                                  ),
                                                  title: Text(addressModel.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                                  subtitle: Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(addressModel.phone),
                                                      Text(addressModel.address),
                                                    ],
                                                  ),
                                                  onTap: () {
                                                    _fireStoreService.setDefaultAddress(addressModel.id);
                                                    setState(() {
                                                      currentAddress = addressModel;
                                                    });
                                                    widget.onSelect(addressModel);
                                                    Navigator.pop(context); // Close the bottom sheet
                                                  },
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                  10.verticalSpace,
                                  CustomButton(
                                    bgColor: AppColors.primaryColor,
                                    title: "Add new address",
                                    onTap: () {
                                      gotoPage(AddAddressPage(), context);
                                    },
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      );
                    },
                  );
                },
                child: Text("Change", style: TextStyle(color: AppColors.primaryColor)),
              ),
            ],
          ),
          StreamBuilder(
            stream: _fireStoreService.getDefaultAddress(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (snapshot.data!.isEmpty) {
                return Text("Select shipping address");
              } else {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(FluentIcons.vehicle_truck_cube_20_regular),
                      title: Text(snapshot.data![index].name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(snapshot.data![index].phone),
                          Text(snapshot.data![index].address),
                        ],
                      ),
                    );
                  },
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
