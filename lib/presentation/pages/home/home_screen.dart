import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../gen/assets.gen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            _buildTitleSubTitle(
              "Sign in to your account",
              "Welcome Back! Please enter your details.",
            ),

            const SizedBox(height: 24),

            Text("Email Address", style: AppTextStyle.body_1_16()),
            const SizedBox(height: 14),

            CustomTextField(

              hintText: "Enter Email",
              borderRadius: 7,
              prefixIcon: SvgPicture.asset(Assets.icons.icon),
              borderColor: Colors.black,


            ),
            const SizedBox(height: 14),

            Text("Password", style: AppTextStyle.body_1_16()),
            const SizedBox(height: 14),

            CustomTextField(

              hintText: "Password",
              borderRadius: 7,
              prefixIcon: SvgPicture.asset(Assets.icons.icon),
              borderColor: Colors.black,


            ),




          ],
        ),
      ),
    );
  }

  Widget _buildTitleSubTitle(String title, String subTitle) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Sign in to your account", style: AppTextStyle.sub_h1_24()),
        const SizedBox(height: 16),
        Text(
          "Welcome Back! Please enter your details.",
          style: AppTextStyle.body_3_12(),
        ),
      ],
    );
  }
}
