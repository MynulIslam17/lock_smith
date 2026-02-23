
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/bottom_nav_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/all_jobs_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/auth_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/patch_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/reusable_multipart_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/my_jobs_controller.dart';

import '../../core/network/set_up_client.dart';
import '../controllers/jobs/attend_job_details_controller.dart';

class AppBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.put(AuthController());
    Get.put(BottomNavController());

   /// controller for network
    Get.put(setUpNetworkClient());

    /// common controllers
    Get.put(BasePostController());
    Get.put(BasePatchController());
    Get.put(ReusableMultipartController());

    ///jobs controller
    Get.put(AllJobsController());
    Get.put(MyJobsController());
    Get.put(JobDetailsController());





  }

}