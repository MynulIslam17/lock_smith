
 import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/controllers/%20profile/get_profile_controller.dart';

class ProfileBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.lazyPut<GetProfileController>(()=>GetProfileController());


  }



 }