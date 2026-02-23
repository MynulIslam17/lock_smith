import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class BottomNavController extends GetxController {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void changeIndex(int index) {
    _currentIndex = index;
    update();
  }

  // Use this after Reset Password to bring them back to Profile
  void goToProfile() {
    _currentIndex = 2;
    update();
  }

  void reset() {
    _currentIndex = 0;
    update();
  }
}