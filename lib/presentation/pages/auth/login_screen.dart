import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/login_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_rich_text.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../../gen/assets.gen.dart';
import '../../widgets/tittle_subtitle.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final loginController = Get.find<LoginController>();

  final emailTEController = TextEditingController();
  final passwordTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 100),

                          buildTitleSubTitle(
                            "Sign in to your account",
                            "Welcome Back! Please enter your details.",
                          ),

                          const SizedBox(height: 32),

                          Text(
                            "Email Address",
                            style: AppTextStyle.body_1_16(),
                          ),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: emailTEController,
                            hintText: "Enter Email",
                            borderRadius: 7,
                            prefixIcon: SvgPicture.asset(Assets.icons.icon),
                            borderColor: Colors.black,
                          ),

                          const SizedBox(height: 20),

                          Text("Password", style: AppTextStyle.body_1_16()),
                          const SizedBox(height: 8),
                          CustomTextField(
                            controller: passwordTEController,
                            hintText: "Password",
                            borderRadius: 7,
                            prefixIcon: SvgPicture.asset(Assets.icons.lock),
                            borderColor: Colors.black,
                            isPassword: true,
                          ),

                          const SizedBox(height: 12),

                          Align(
                            alignment: Alignment.topRight,
                            child: CustomRichText(
                              parts: [
                                TextPart(
                                  text: "Forgot Password?",
                                  style: AppTextStyle.body_2_14(
                                    color: AppColors.red500,
                                  ),
                                  onTap: () {
                                    Get.toNamed(AppRoutes.forgetPass);
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 40),

                          GetBuilder<LoginController>(
                            builder: (controller) {
                              return CustomButton(
                                isLoading: controller.isLoading,
                                text: "Sign In",
                                onPressed: _signInHandler,
                              );
                            },
                          ),

                          const SizedBox(height: 24),

                          Align(
                            alignment: Alignment.center,
                            child: CustomRichText(
                              parts: [
                                TextPart(
                                  text: "Don’t have an account? ",
                                  style: AppTextStyle.body_2_14(
                                    color: Colors.black,
                                  ),
                                ),
                                TextPart(
                                  text: "Sign Up",
                                  style: AppTextStyle.body_2_14(
                                    color: AppColors.red500,
                                  ),
                                  onTap: () {
                                    Get.toNamed(AppRoutes.signup);
                                  },
                                ),
                              ],
                            ),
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
      ),
    );
  }

  /// login handler============================

  void _signInHandler() async {
    String email = emailTEController.text.trim();
    String password = passwordTEController.text.trim();

    if (email.trim().isEmpty || password.trim().isEmpty) {
      SnackbarService.error("Email and password are required");
      return;
    }

    bool result = await loginController.login(email: email, password: password);

    if (result) {
      Get.offAllNamed(AppRoutes.bottomNav);
    } else {
      SnackbarService.error(
        loginController.errorMessage ?? "Something went Wrong",
      );
    }
  }
}
