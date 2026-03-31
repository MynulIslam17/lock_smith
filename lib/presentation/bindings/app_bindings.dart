
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/bottom_nav_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/all_jobs_controller.dart';

import 'package:lock_smith_car_service/presentation/controllers/common_controller/patch_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/reusable_multipart_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/my_jobs_controller.dart';

import '../../core/network/network_controller.dart';
import '../../core/network/set_up_client.dart';
import '../../core/storage/auth_controller.dart';
import '../controllers/jobs/attend_job_details_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(setUpNetworkClient(), permanent: true);
    Get.put(BottomNavController(), permanent: true);
    Get.put(BasePostController(), permanent: true);
    Get.put(BasePatchController(), permanent: true);
    Get.put(ReusableMultipartController(), permanent: true);
    Get.put(NetworkController(), permanent: true);
  }
}