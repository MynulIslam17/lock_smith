import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/tittle_subtitle.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (controller, constraint) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraint.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    buildTitleSubTitle("Reset Password", "Enter a new password"),

                    const SizedBox(height: 32,),


                     CustomTextField(
                     title: "New Password",
                     hintText: "Enter password",
                       isPassword: true,
                       isObscureText: true,
                       borderColor: Colors.black,

                     ),

                    const SizedBox(height: 32,),

                    CustomTextField(
                      title: "Confirm Password",
                      hintText: "Confirm Password",
                      isPassword: true,
                      isObscureText: true,
                      borderColor: Colors.black,

                    ),



                    const SizedBox(height: 32,),

                    CustomButton(
                      text: "Send OTP",
                      onPressed: () {
                        /// Login logic

                        _bottomSheet();

                      },
                    ),



                  ],
                ),
              ),
            ),
          );
          
        },
      ),
    );
  }


  /// bottom sheet method
  void _bottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return TweenAnimationBuilder<double>(
          // Increased duration slightly for a smoother "sweep" up
          duration: const Duration(milliseconds: 700),
          // easeOutCubic is very smooth and doesn't overshoot/error
          curve: Curves.easeOutCubic,
          tween: Tween(begin: 0.0, end: 1.0),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                // Moves from 100 pixels down to 0 pixels
                offset: Offset(0, 100 * (1 - value)),
                child: child,
              ),
            );
          },
          child: SafeArea(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 12),
                  // Handle bar
                  Container(
                    width: 40,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColors.red500,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Success Icon Circle
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: AppColors.red100.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          color: AppColors.red500,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.check, color: Colors.red),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  Text("Password Changed!", style: AppTextStyle.sub_h3_18()),
                  const SizedBox(height: 10),
                  Text(
                    "Return to the login page to enter your account with your new password.",
                    style: AppTextStyle.body_2_14(),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),

                  CustomButton(
                    text: "Back to login",
                    onPressed: () {
                      Get.back(); // Use Get.back() if using GetX
                    },
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }




}
