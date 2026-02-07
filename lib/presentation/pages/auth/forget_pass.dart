import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/core/utils/validators.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../../core/constants/app_text_style.dart';
import '../../../core/constants/app_url.dart';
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

  final forgetController=Get.find<BasePostController>();



  final emailController=TextEditingController();




  final _formKey=GlobalKey<FormState>();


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

              child: Form(
                key: _formKey,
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
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      controller: emailController,
                      hintText: "Enter Email",
                      borderRadius: 7,
                      prefixIcon: SvgPicture.asset(Assets.icons.icon),
                      borderColor: Colors.black,
                      validator: (value)=>validateEmail(value),
                    ),

                    const SizedBox(height: 32,),

                    GetBuilder<BasePostController>(builder: (controller){

                      return CustomButton(
                        isLoading: controller.isLoading,
                        text: "Send OTP",
                        onPressed:_forgetButtonHandler,
                      );

                    })


                  ],
                ),
              ),
            ),


          ),
        );

      }),

    );
  }



  void _forgetButtonHandler()async{


    if(_formKey.currentState!.validate()){


      Map<String,dynamic>body={
        "email":emailController.text
      };


      bool result=await forgetController.postWithTempToken(url: AppUrl.forgetPass, body: body);





      if(result){

        String? token = forgetController.getToken;


        print("$token=>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");


        Get.toNamed(AppRoutes.pinCode,arguments: {
          "tempToken":token,
          "email":emailController.text.trim()

        });



      }else{

        SnackbarService.error(forgetController.errorMessage ?? "Something Went wrong");

      }



    }





  }






}
