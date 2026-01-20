import 'package:flutter/material.dart';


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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _moveToNextPage();
  }


  void _moveToNextPage ()async{


    await Future.delayed(Duration(seconds: 4));


    Get.offNamed(AppRoutes.bottomNav);



  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.red500,

      body: Center(child: Assets.gifs.key.image(width: 310, height: 200)),
    );
  }
}
