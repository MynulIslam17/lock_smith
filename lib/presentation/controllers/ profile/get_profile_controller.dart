import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/profile_model.dart';

class GetProfileController extends GetxController {
  // Private state variables
  ProfileResponse? _profileResponse;
  bool _isLoading = false;
  String? _errorMessage;

  // Public getters
  ProfileResponse? get profileResponse => _profileResponse;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Fetches user profile from API
  Future<bool> getProfile() async {
    _errorMessage = null;
    _isLoading = true;
    update(); // Trigger loading state UI update

    try {
      final NetworkResponse response =
      await Get.find<NetworkCaller>().getRequest(url: AppUrl.getProfile);

      if (response.isSuccess && response.body != null) {
        _profileResponse = ProfileResponse.fromJson(response.body!);
        _errorMessage = null;
        return true;
      } else {
        _errorMessage = response.errorMessage?.isNotEmpty == true
            ? response.errorMessage
            : "Failed to load profile";
        return false;
      }
    } catch (e, stackTrace) {


      _errorMessage = 'Network error. Please check your connection.';
      return false;
    } finally {
      _isLoading = false;
      update();
    }
  }

  /// Optional: Clear profile data (e.g., on logout)
  void clearProfile() {
    _profileResponse = null;
    _errorMessage = null;
    update();
  }
}