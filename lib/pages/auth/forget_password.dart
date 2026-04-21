import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shopease/constants/colors.dart';
import 'package:shopease/constants/images.dart';
import 'package:shopease/constants/padding_sizes.dart';
import 'package:shopease/firebase/auth_service/auth_service.dart';
import 'package:shopease/utils/helper_functions.dart';
import 'package:shopease/widgets/buttons/custom_button.dart';
import 'package:shopease/widgets/text/heading.dart';
import 'package:shopease/widgets/text/subtitle.dart';
import 'package:shopease/widgets/textfield/custom_textfield.dart';
import 'package:toastification/toastification.dart';

class ForgetPasswordPage extends StatelessWidget {
  ForgetPasswordPage({super.key});

  final AuthService _authService = AuthService();
  TextEditingController emailController =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forget password"),
      ),

      body: Padding(
        padding: defaultPadding,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ILLUSTRATION
          
              Image.asset(AppImages.forget),
          
              HeadingText(
                text: "Forget password?",
                fontSize: 20.sp,
              ),
          
          
              SubtitleText(
                text: "Provide your account email for which you want to reset your password", 
                fontSize: 15.sp
              ),
          
              30.verticalSpace,
          
              CustomTextField(
                controller: emailController,
                prefixIcon: FluentIcons.mail_16_regular,
                hintText: "Enter email",
              ),
          
              10.verticalSpace,
          
              CustomButton(
                title: "Send email", 
                bgColor:AppColors.primaryColor, 
                onTap: (){
                  _authService.resetPassword(emailController.text)
                  .then((value){
          
                    displayMessage("A password reset email has been sent", context);
          
          
                  });
                }
              )
          
              
            ],
          ),
        ),
      ),
    );
  }
}