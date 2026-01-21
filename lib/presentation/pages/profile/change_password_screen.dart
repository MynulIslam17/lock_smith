import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_rich_text.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Change Password"),
        leading:IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios)),
        centerTitle: true,
      ),


      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 20),
        child: Column(
          children: [


            CustomTextField(
              title: 'Old Password',
              hintText: "Enter password",
              isPassword: true,
              isObscureText: true,
            ),

            const SizedBox(height: 16,),
            CustomTextField(
              title: 'Set New Password',
              hintText: "Enter password",
              isPassword: true,
              isObscureText: true,
            ),

            const SizedBox(height: 16,),
            CustomTextField(
              title: 'Re-enter new Password',
              hintText: "Enter password",
              isPassword: true,
              isObscureText: true,
              suffixIcon: SvgPicture.asset("assets/icons/lock.svg"),
            ),


             const SizedBox(height: 10,),

             Align(
               alignment: Alignment.topRight,
               child: CustomRichText(parts: [

               TextPart(text: "Forgot password?",style: AppTextStyle.body_3_12(),onTap:(){} )

               ]),
             ),
            const SizedBox(height: 32,),

            CustomButton(
              text: "Reset Password",
              onPressed: (){},
            )



          ],
        ),
      ),




    );
  }
}
