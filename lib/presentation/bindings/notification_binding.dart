import 'package:get/get.dart';

import '../controllers/notification/notification_contoller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<NotificationController>(() => NotificationController());

  }

}