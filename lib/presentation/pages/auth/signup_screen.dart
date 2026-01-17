import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../../core/constants/app_text_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/tittle_subtitle.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isSelected = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: LayoutBuilder(
        builder: (context, constraint) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraint.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        buildTitleSubTitle(
                          "Sign up to your account",
                          "Welcome Back! Please enter your details.",
                        ),
            
                        const SizedBox(height: 24),
            
                        /// name section
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                title: "First Name",
                                hintText: "Enter Name",
            
                                borderRadius: 8,
                              ),
                            ),
            
                            const SizedBox(width: 16),
            
                            Expanded(
                              child: CustomTextField(
                                title: "Last Name",
                                hintText: "Enter Name",
            
                                borderRadius: 8,
                              ),
                            ),
                          ],
                        ),
            
                        const SizedBox(height: 16),
            
                        CustomTextField(
                          title: "Email",
                          hintText: "Enter Email",
                          prefixIcon: SvgPicture.asset(Assets.icons.icon),
                        ),
            
                        const SizedBox(height: 16),
            
                        CustomTextField(
                          title: "Phone",
                          hintText: "Enter Phone Number",
                          prefixIcon: SvgPicture.asset(Assets.icons.device),
                        ),
            
                        const SizedBox(height: 16),
            
                        CustomTextField(
                          title: "Date of Birth",
                          hintText: "DD-MM-YY",
                          prefixIcon: SvgPicture.asset(Assets.icons.calander),
                        ),
            
                        const SizedBox(height: 16),
            
                        CustomTextField(
                          title: "Password",
                          hintText: "Enter password",
                          isObscureText: true,
                          isPassword: true,
                          prefixIcon: SvgPicture.asset(Assets.icons.lock),
                        ),
                        const SizedBox(height: 32),
            
                        Row(
                          children: [
                            Checkbox(
                              value: _isSelected,
                              activeColor: AppColors.red500,
                              onChanged: (value) {
                                setState(() {
                                  _isSelected = value!;
                                });
                              },
                            ),
                            
                            
                            Expanded(child: Text("By creating an account, I accept the Terms & Conditions & Privacy Policy.",style: TextStyle(color: AppColors.green400),))
                            
                            
                          ],
                        ),
            
                        const SizedBox(height: 32),
            
                        CustomButton(
                          text: "Sign Up",
                          onPressed:_signupHandler
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }



  /// helper method

 void _signupHandler() async{


    Get.toNamed(AppRoutes.otherInformation);


 }




}
