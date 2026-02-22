import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {


  List<Map<String, dynamic>> profileItems = [
    {"title": "Change Password", "icon": "assets/icons/lock.svg"},

    {"title": "Privacy policy", "icon": "assets/icons/sheild.svg"},

    {"title": "Terms & conditions", "icon": "assets/icons/infoo.svg"},

    {"title": "About us", "icon": "assets/icons/faq.svg"},
    {"title": "Support", "icon": "assets/icons/hedphone.svg"},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      
      appBar: AppBar(
        
        title: Text("Setting"),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios)),
      ),


      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
        
            children: [
        
        
        
              ...List.generate(profileItems.length, (index){
        
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
                  child: Card(
                    color: Colors.white,
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
        
        
                      leading: SvgPicture.asset(profileItems[index]["icon"]),
                      
                      title: Text(profileItems[index]["title"]),
        
                      trailing: SvgPicture.asset("assets/icons/arrow.svg"),
        
                      onTap: (){
        
                        if(index==0){
        
                          Get.toNamed(AppRoutes.changePass);
        
                        }else if(index==1){
        
                          Get.toNamed(AppRoutes.privacy);
        
                        }else if(index==2){
                          Get.toNamed(AppRoutes.terms);
        
                        }else if(index==3){
        
                          Get.toNamed(AppRoutes.aboutUs);
        
                        }else{
                          Get.toNamed(AppRoutes.support);
        
                        }
        
        
        
                      },
        
        
        
        
        
        
        
        
                    ),
                  ),
                );
        
              })
        
        
        
            ],
        
          ),
        ),
      ),





    );
  }


  _optionBuilder(int index){





  }



}
