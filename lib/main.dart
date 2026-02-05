

 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/bindings/app_bindings.dart';
import 'package:lock_smith_car_service/routes/app_pages.dart';



 import 'package:flutter/material.dart';
 import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'core/constants/app_colors.dart'; // Make sure this is added in pubspec.yaml

 Future<void> main() async {
  // Ensure Widgets are initialized before loading async code
  WidgetsFlutterBinding.ensureInitialized();

  // Load the .env file
  await dotenv.load(fileName: ".env");

  runApp(MyApp());
 }


 class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

   return ScreenUtilInit(
    designSize: const Size(360, 690),
    minTextAdapt: true,
    splitScreenMode: true,
     builder: (context,child){
      return GetMaterialApp(
       debugShowCheckedModeBanner: false,
       title: 'LockSmith Car Service',

       theme: ThemeData(
        appBarTheme: AppBarTheme(
         backgroundColor: Colors.white,
         titleTextStyle: AppTextStyle.sub_h3_18(color: AppColors.black400),

        ),
        primarySwatch: Colors.blue,
        useMaterial3: true,
       ),
       initialRoute: AppPages.initialRoutes,
       getPages:AppPages.pages,
       initialBinding: AppBindings(),

      );
     },
   );
  }
 }



