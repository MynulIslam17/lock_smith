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





  void _moveToNextPage() async {
    try {
      ///1. Attempt to load/refresh user session (validates token + fetches user data)
      await authController.loadUserData();

     await Future.delayed(Duration(seconds: 3));
      /// 2. Check actual login state AFTER validation
      if (authController.isLoggedIn) {
        Get.offAllNamed(AppRoutes.bottomNav);
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      /// 3. Handle expired/invalid tokens gracefully
      authController.logout(); // Clear stale data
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
