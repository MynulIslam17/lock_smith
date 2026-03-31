import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../controllers/jobs/all_jobs_controller.dart';
import '../controllers/jobs/attend_job_details_controller.dart';
import '../controllers/jobs/my_jobs_controller.dart';

class BottomNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AllJobsController());
    Get.lazyPut(() => MyJobsController());
    Get.lazyPut(() => JobDetailsController());
  }
}