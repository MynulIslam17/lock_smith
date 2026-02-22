
 import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/controllers/%20profile/get_profile_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/%20profile/invoice_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/%20profile/job_payment_history_controller.dart';

class ProfileBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.lazyPut<GetProfileController>(()=>GetProfileController());
    Get.lazyPut<JobPaymentHistoryController>(()=>JobPaymentHistoryController());
    Get.lazyPut<InvoiceController>(()=>InvoiceController());


  }



 }