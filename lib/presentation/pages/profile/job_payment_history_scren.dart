
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/utils/status.dart';
import 'package:lock_smith_car_service/presentation/widgets/car_info_card.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lock_smith_car_service/presentation/widgets/job_card.dart';
import 'package:lock_smith_car_service/presentation/widgets/job_status_card.dart';

import '../../../gen/assets.gen.dart';
import '../../../routes/app_routes.dart';

class JobPaymentHistoryScren extends StatefulWidget {
  const JobPaymentHistoryScren({super.key});

  @override
  State<JobPaymentHistoryScren> createState() => _JobPaymentHistoryScrenState();
}

class _JobPaymentHistoryScrenState extends State<JobPaymentHistoryScren> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Job Payment History "),
        leading:IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios)),
        centerTitle: true,
      ),


      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [


                CustomTextField(

                  hintText: "Search jobs",
                  prefixIcon: SvgPicture.asset(Assets.icons.search),

                ),

                const SizedBox(height: 16,),


                JobStatusCard(status: jobStatus.completed, onTap: (){

                  Get.toNamed(AppRoutes.jobInvoice);

                },btnText: "View Invoice",)



              ],
            ),
          ),
        ),
      ),






    );
  }
}
