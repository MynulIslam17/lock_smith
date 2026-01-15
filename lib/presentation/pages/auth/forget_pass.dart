import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../../core/constants/app_text_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/tittle_subtitle.dart';

class ForgetPass extends StatefulWidget {
  const ForgetPass({super.key});

  @override
  State<ForgetPass> createState() => _ForgetPassState();
}

class _ForgetPassState extends State<ForgetPass> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,

      body: LayoutBuilder(builder: (context,constraint){

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ConstrainedBox(constraints: BoxConstraints(
            minHeight: constraint.maxHeight
          ),

            child: IntrinsicHeight(

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  buildTitleSubTitle(
                    "Forgot Password",
                    "Please enter your email address to reset password.",
                  ),

                  const SizedBox(height: 24,),

                  CustomTextField(
                    hintText: "Enter Email",
                    borderRadius: 7,
                    prefixIcon: SvgPicture.asset(Assets.icons.icon),
                    borderColor: Colors.black,
                  ),

                  const SizedBox(height: 32,),

                  CustomButton(
                    text: "Send OTP",
                    onPressed: () {
                      // Login logic
                      Get.toNamed(AppRoutes.pinCode);
                    },
                  ),


                ],
              ),
            ),


          ),
        );

      }),

    );
  }


}
