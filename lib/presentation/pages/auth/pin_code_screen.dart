import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_rich_text.dart';
import 'package:lock_smith_car_service/presentation/widgets/tittle_subtitle.dart';

import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/custom_button.dart';

class PinCodeScreen extends StatefulWidget {
  const PinCodeScreen({super.key});

  @override
  State<PinCodeScreen> createState() => _PinCodeScreenState();
}

class _PinCodeScreenState extends State<PinCodeScreen> {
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




}
