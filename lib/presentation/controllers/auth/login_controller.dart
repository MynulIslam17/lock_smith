import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import '../../../core/storage/auth_controller.dart';
import '../../../data/user_model.dart';

class LoginController extends GetxController {
  UserModel? _userModel;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get userModel => _userModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      update();
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    update();

    try {
      final NetworkResponse response = await Get.find<NetworkCaller>().postRequest(
        url: AppUrl.login,
        body: {
          'email': email.trim(),
          'password': password.trim(),
        },
        isFromLogin: true,
      );

      if (response.isSuccess && response.body != null) {
        final loginResponse = LoginResponse.fromJson(response.body!);
        _userModel = loginResponse.user.copyWith(token: loginResponse.token);

        await Get.find<AuthController>().saveUserData(
          model: _userModel!,
          token: loginResponse.token,
        );

        return true;
      } else {
        _errorMessage = response.errorMessage;
        return false;
      }
    } catch (e) {
      _errorMessage = 'Something went wrong. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      update();
    }
  }
}