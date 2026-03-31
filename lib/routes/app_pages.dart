
import 'package:lock_smith_car_service/presentation/bindings/bottom_nav_bindings.dart';
import 'package:lock_smith_car_service/presentation/bindings/notification_binding.dart';
import 'package:lock_smith_car_service/presentation/bindings/profile_bindings.dart';
import 'package:lock_smith_car_service/presentation/pages/about/about_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/about/privacy_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/about/supprt_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/about/terms_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/forget_pass.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/location_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/login_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/other_information.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/pin_code_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/reset_password_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/auth/signup_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/home/home_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/job/my_attempt_job_details.dart';
import 'package:lock_smith_car_service/presentation/pages/job/job_details_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/notification/notification_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/change_password_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/job_invoice_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/job_payment_history_scren.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/personal_information.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/settings_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/splash/splash_screen.dart';

import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/widgets/common/main_bottom_nav.dart';

import '../presentation/bindings/auth/auth_bindings.dart';
import 'app_routes.dart';

abstract class AppPages {

  static const String initialRoutes=AppRoutes.splash;


  static final pages=[

    GetPage(name: AppRoutes.splash, page:()=> SplashScreen()),
    GetPage(name: AppRoutes.home, page:()=> HomeScreen()),

    /// auth ========
    GetPage(name: AppRoutes.login, page:()=> LoginScreen(),binding: AuthBindings()),
    GetPage(name: AppRoutes.signup, page:()=> SignupScreen()),
    GetPage(name: AppRoutes.forgetPass, page:()=> ForgetPass()),
    GetPage(name: AppRoutes.resetPass, page:()=> ResetPasswordScreen()),
    GetPage(name: AppRoutes.pinCode, page:()=> PinCodeScreen()),
    GetPage(name: AppRoutes.otherInformation, page:()=> OtherInformation()),
    GetPage(name: AppRoutes.location, page:()=> LocationScreen()),



    ///====bottomNav
    GetPage(name: AppRoutes.bottomNav, page:()=>MainBottomNav(),binding: BottomNavBinding()),

    /// MyJobs
    GetPage(name: AppRoutes.jobDetails, page:()=>JobDetailsScreen()),
    GetPage(name: AppRoutes.myAttemptJobDetails, page:()=>MyAttemptJobDetails()),


    //// profile

    GetPage(name: AppRoutes.personalInfo, page:()=>PersonalInformation(),
    binding: ProfileBindings()),
    GetPage(name: AppRoutes.settingScreen, page:()=>SettingsScreen()),
    GetPage(name: AppRoutes.changePass, page:()=>ChangePasswordScreen()),


    /// about app=============


    GetPage(name: AppRoutes.privacy, page:()=>PrivacyScreen()),
    GetPage(name: AppRoutes.terms, page:()=>TermsScreen()),
    GetPage(name: AppRoutes.aboutUs, page:()=>AboutScreen()),
    GetPage(name: AppRoutes.support, page:()=>SupportScreen()),
    GetPage(name: AppRoutes.jobPaymentHistory, page:()=>JobPaymentHistoryScren(),binding:ProfileBindings()),
    GetPage(name: AppRoutes.jobInvoice, page:()=>JobInvoiceScreen(),binding: ProfileBindings()),


    //notificaiton
    GetPage(name: AppRoutes.notification, page:()=>NotificationScreen(),binding: NotificationBinding()),



  ];



}