





import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../routes/app_routes.dart';
import 'network_caller.dart';

NetworkCaller setUpNetworkClient() {
 return NetworkCaller(
  onUnAuthorize: _onUnAuthorize,
  accessToken: () =>  "aafafafafafaffafa",
 );
}

Future<void> _onUnAuthorize() async {
 Get.offAllNamed(AppRoutes.login); // Go to login if token invalid
}
//Get.find<AuthController>().accessToken