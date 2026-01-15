

 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:get/get.dart';
import 'package:lock_smith_car_service/routes/app_pages.dart';




void main(){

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
        primarySwatch: Colors.blue,
        useMaterial3: true,
       ),
       initialRoute: AppPages.initialRoutes,
       getPages:AppPages.pages,

      );
     },
   );
  }
 }



