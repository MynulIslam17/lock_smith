
import 'package:lock_smith_car_service/presentation/pages/auth/forget_pass.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/location_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/login_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/other_information.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/pin_code_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/reset_password_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/signup_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/home/home_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/job/in_progress_job_details.dart';
import 'package:lock_smith_car_service/presentation/pages/job/job_details_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/splash/splash_screen.dart';

import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/widgets/common/main_bottom_nav.dart';

import 'app_routes.dart';

abstract class AppPages {

  static const String initialRoutes=AppRoutes.splash;


  static final pages=[

    GetPage(name: AppRoutes.splash, page:()=> SplashScreen()),
    GetPage(name: AppRoutes.home, page:()=> HomeScreen()),

    /// auth ========
    GetPage(name: AppRoutes.login, page:()=> LoginScreen()),
    GetPage(name: AppRoutes.signup, page:()=> SignupScreen()),
    GetPage(name: AppRoutes.forgetPass, page:()=> ForgetPass()),
    GetPage(name: AppRoutes.resetPass, page:()=> ResetPasswordScreen()),
    GetPage(name: AppRoutes.pinCode, page:()=> PinCodeScreen()),
    GetPage(name: AppRoutes.otherInformation, page:()=> OtherInformation()),
    GetPage(name: AppRoutes.location, page:()=> LocationScreen()),



    ///====bottomNav
    GetPage(name: AppRoutes.bottomNav, page:()=>MainBottomNav()),

    /// MyJobs
    GetPage(name: AppRoutes.jobDetails, page:()=>JobDetailsScreen()),
    GetPage(name: AppRoutes.inProgressJobDetails, page:()=>InProgressJobDetails()),


  ];



}