import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_rich_text.dart';
import 'package:lock_smith_car_service/presentation/widgets/tittle_subtitle.dart';
import 'package:pinput/pinput.dart';

import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/custom_button.dart';

class PinCodeScreen extends StatefulWidget {
  const PinCodeScreen({super.key});

  @override
  State<PinCodeScreen> createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
  String? tempToken;
  String? email;

  TextEditingController pinTEController = TextEditingController();

  late final BasePostController verifyController;
  late final BasePostController resendController;
  final _formKey = GlobalKey<FormState>();

  /// resend  code timer par=========================================

  int _resendCooldown = 0; // seconds remaining
  Timer? _resendTimer;

  void _handleResend() async{



    await _resendOtp();

    // Reset cooldown & start timer
    setState(() {
      _resendCooldown = 30;
    });

    _resendTimer?.cancel(); // Cancel any existing timer
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCooldown > 0) {
        setState(() {
          _resendCooldown--;
        });
      } else {
        timer.cancel();
      }
    });


  }

  Future<void> _resendOtp() async {
    if (email == null || tempToken == null) {
      return SnackbarService.error("Missing required data. Please go back and try again.");
    }

    pinTEController.clear();

    bool result = await resendController.postWithTempToken(
      url: AppUrl.resendOtp,
      body: {"email": email!},
      tempToken: tempToken!,
    );

    if (result) {
      tempToken= resendController.getToken;
   // Optional: clear old OTP
      SnackbarService.success("OTP resent successfully!");
    } else {

      SnackbarService.error(resendController.errorMessage ?? "Failed to resend OTP");
    }
  }

  ///=====================================================

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    verifyController = Get.put(BasePostController(), tag: 'verify');
    resendController = Get.put(BasePostController(), tag: 'resend');

    final args = Get.arguments;
    if (args != null && args is Map<String, dynamic>) {
      tempToken = args["tempToken"] as String?;
      email = args["email"] as String?;
    }
  }


  @override
  void dispose() {
    _resendTimer?.cancel();
    pinTEController.dispose();
    Get.delete(tag: 'verify');
    Get.delete(tag: 'resend');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraint) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraint.maxHeight),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      buildTitleSubTitle(
                        "Verify Email",
                        "Please check your email and enter the code",
                      ),
                      const SizedBox(height: 32),

                      _buildOtpInput(),

                      const SizedBox(height: 32),

                      GetBuilder<BasePostController>(
                        tag: "verify",
                        builder: (controller) {
                          return CustomButton(
                            isLoading: controller.isLoading,
                            text: "Verify Email",
                            onPressed: _verifyEmailHandler,
                          );
                        },
                      ),

                      const SizedBox(height: 47),

                      GetBuilder<BasePostController>(
                          tag: "resend",
                          builder: (resendController){


                        return Align(
                          alignment: Alignment.center,
                          child: CustomRichText(
                            parts: [
                              TextPart(text: "Didn’t receive code ? "),
                              TextPart(
                                text: _resendCooldown > 0
                                    ? "Resend in  $_resendCooldown sec"
                                    : resendController.isLoading ?   "Sending ..." : "Resend it",
                                style: TextStyle(
                                  color: _resendCooldown > 0
                                      ? AppColors.red200
                                      : AppColors.red500,
                                ),
                                onTap: _resendCooldown == 0
                                    ? _handleResend
                                    : null,
                              ),
                            ],
                          ),
                        );

                      })
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// pin code widget

  Widget _buildOtpInput() {
    // 1. The default look (Light red circle, thin border)
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: AppTextStyle.h4_24_600(color: AppColors.red500),
      decoration: BoxDecoration(
        color: AppColors.red50,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.red200),
      ),
    );

    // 2. The look when a circle is clicked (Darker border)
    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColors.red500, width: 2),
      ),
    );

    // 3. The look after the number is entered
    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color: AppColors.red100.withOpacity(0.5),
      ),
    );

    return Pinput(
      length: 6,
      controller: pinTEController,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      submittedPinTheme: submittedPinTheme,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      // Adds the gap between the circles
      separatorBuilder: (index) => const SizedBox(width: 10),
      showCursor: true,
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            width: 20,
            height: 2,
            color: AppColors.red500,
          ),
        ],
      ),
      onCompleted: (pin) {},
      validator: (value) {
        if (value != null && value.length < 6) {
           return "Fill all the fields";
        }
        return null;
      },
    );
  }

  /// verify email handler

  void _verifyEmailHandler() async {
    if (_formKey.currentState!.validate()) {
      if (tempToken == null) {
        return SnackbarService.error("Token missing");
      }

      bool result = await verifyController.postWithTempToken(
        url: AppUrl.verifyOtp,
        body: {"otp": pinTEController.text},

        tempToken: tempToken,
      );

      if (result) {

        Get.toNamed(AppRoutes.resetPass);
      } else {
        SnackbarService.error(
          verifyController.errorMessage ?? "Something went wrong",
        );
      }
    }
  }
}
