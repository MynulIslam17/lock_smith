import 'package:flutter/material.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/auth_controller.dart';


import '../../../core/constants/app_colors.dart';
import '../../../gen/assets.gen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  final authController=Get.find<AuthController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _moveToNextPage();
  }





  void _moveToNextPage ()async{


    await Future.delayed(Duration(seconds: 3));


    bool isLogin= authController.isLoggedIn;


    if(!isLogin){
      Get.offAllNamed(AppRoutes.otherInformation);
    }else{
      Get.offAllNamed(AppRoutes.login);
    }



  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffDB2424),

      body: Center(child: Assets.gifs.key.image(width: 310, height: 200)),
    );
  }
}
