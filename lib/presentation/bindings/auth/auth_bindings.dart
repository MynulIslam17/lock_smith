
import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/login_controller.dart';

class AuthBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.lazyPut<LoginController>(() => LoginController());



  }



}