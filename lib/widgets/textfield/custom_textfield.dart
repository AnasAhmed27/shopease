import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  TextEditingController? controller;
  String? hintText;
  IconData? prefixIcon;
  TextInputType? keyboardType;
  int maxLines;
  GlobalKey<FormState>? formkey;
  String? Function(String? value)? validator;

  CustomTextField(
      {super.key,
      this.controller,
      this.hintText,
      this.prefixIcon,
      this.formkey,
      this.validator,
      this.keyboardType = TextInputType.text,
      this.maxLines = 1
      });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(color: Colors.grey.shade600),
      maxLines: maxLines,
      keyboardType: keyboardType,
      controller: controller,
      autofocus: false,
      decoration: InputDecoration(
        contentPadding:const EdgeInsets.symmetric(vertical: 15, horizontal: 15).r,
        hintText: hintText,
        prefixIcon: prefixIcon != null
            ? Icon(
                prefixIcon,
                color: Colors.grey.shade500,
              )
            : null,
      ),
      validator: validator,
    );
  }
}
