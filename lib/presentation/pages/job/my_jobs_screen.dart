import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/utils/status.dart';
import 'package:lock_smith_car_service/presentation/widgets/attend_date_field.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_image_container.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lock_smith_car_service/presentation/widgets/job_card.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';


import '../../../core/constants/app_colors.dart';
import '../../../gen/assets.gen.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_tabbar.dart';
import '../../widgets/job_status_card.dart';

class MyJobsScreen extends StatefulWidget {
  const MyJobsScreen({super.key});

  @override
  State<MyJobsScreen> createState() => _MyJobsScreenState();
}

class _MyJobsScreenState extends State<MyJobsScreen>    with TickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              title: Text('My Jobs'),
              pinned: true,
              floating: true,
              snap: false,
              centerTitle: true,
              surfaceTintColor: Colors.transparent,
              backgroundColor: Colors.white,
              forceElevated: innerBoxIsScrolled,
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(55),
                child: CustomPillTabBar(tabController: _tabController),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [

            _buildJobList(6, jobStatus.reqPending,"Total Req Pending"),
            _buildJobList(4, jobStatus.inProgress,"Total In progress"),
            _buildJobList(6, jobStatus.completed,"Total Completed"),
            _buildJobList(2, jobStatus.incompleted,"Total Incomplete"),
            _buildJobList(1, jobStatus.rejected,"Total Req Rejected"),

          ],
        ),
      ),
    );
  }

  Widget _buildJobList(int count, jobStatus status, String label) {
    return CustomScrollView(
      slivers: [
        // Header section with internal padding
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("$label ($count)", style: AppTextStyle.sub_h3_18()),
                SizedBox(height: 16),
                CustomTextField(
                  hintText: "Search jobs",
                  prefixIcon: Icon(Icons.search),
                ),
              ],
            ),
          ),
        ),

        // List with horizontal padding only (vertical spacing via card margin)
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 12), // vertical spacing
                  child: JobStatusCard(
                    status:status ,
                    onTap: (){

                      if(status==jobStatus.reqPending){
                        Get.toNamed(AppRoutes.inProgressJobDetails,arguments: jobStatus.reqPending);
                      }

                      else if(status==jobStatus.inProgress){

                        Get.toNamed(AppRoutes.inProgressJobDetails,arguments: jobStatus.inProgress);

                      }else if(status==jobStatus.completed){

                        Get.toNamed(AppRoutes.inProgressJobDetails,arguments: jobStatus.completed);



                      }else if(status==jobStatus.incompleted){

                        Get.toNamed(AppRoutes.inProgressJobDetails,arguments: jobStatus.incompleted);

                      }else{

                        Get.toNamed(AppRoutes.inProgressJobDetails,arguments: jobStatus.rejected);

                      }




                    },

                  ),
                );
              },
              childCount: count,
            ),
          ),
        ),
      ],
    );
  }


}

