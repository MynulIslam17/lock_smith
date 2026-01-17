import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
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

  TextEditingController pinTEController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraint) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraint.maxHeight),
              child: IntrinsicHeight(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        
                        buildTitleSubTitle("Verify Email", "Please check your email and enter the code"),
                        const SizedBox(height: 32,),

                        _buildOtpInput(),



                        const SizedBox(height: 32,),


                        CustomButton(
                          text: "Verify Email",
                          onPressed: () {
                            // Login logic
                            Get.toNamed(AppRoutes.resetPass);

                          },
                        ),

                        const SizedBox(height: 47,),


                        Align(
                          alignment: Alignment.center,
                          child: CustomRichText(parts: [

                            TextPart(text: "Didn’t receive code?"),
                            TextPart(text: " Resend it",style: TextStyle(color: AppColors.red500),onTap: (){}),



                          ]),
                        )


                      ])),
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
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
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
      onCompleted: (pin) {

      },
    );
  }



}
