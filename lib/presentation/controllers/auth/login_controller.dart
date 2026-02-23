import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/auth_controller.dart';
import '../../../data/user_model.dart';


class LoginController extends GetxController {
  UserModel? _userModel;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get userModel => _userModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  @override
  void onClose() {
    _userModel = null;
    _errorMessage = null;
    super.onClose();
  }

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
      final body = {
        'email': email.trim(),
        'password': password.trim(),
      };

      final NetworkResponse response = await Get.find<NetworkCaller>().postRequest(
        url: AppUrl.login,
        body: body,
      );

      if (response.isSuccess && response.body != null) {
        final loginResponse = LoginResponse.fromJson(response.body!);

        // ✅ Attach token using copyWith
        _userModel = loginResponse.user.copyWith(token: loginResponse.token);

        // ✅ Save session
        await Get.find<AuthController>().saveUserData(
          model: _userModel!,
          token: loginResponse.token,
        );


        return true;
      } else {
        _errorMessage = response.errorMessage?.isNotEmpty == true
            ? response.errorMessage
            : "Invalid email or password";
        return false;
      }
    } catch (e, stackTrace) {
      _errorMessage = _mapExceptionToMessage(e);
      return false;
    } finally {
      _isLoading = false;
      update();
    }
  }

  String _mapExceptionToMessage(Object e) {
    final errorString = e.toString().toLowerCase();

    if (errorString.contains('socketexception') ||
        errorString.contains('network')) {
      return "No internet connection. Please check your network.";
    } else if (errorString.contains('timeout')) {
      return "Request timed out. Please try again.";
    } else if (errorString.contains('401') ||
        errorString.contains('unauthorized') ||
        errorString.contains('invalid credentials')) {
      return "Invalid email or password";
    } else if (errorString.contains('404')) {
      return "Server not found. Please try again later.";
    } else if (errorString.contains('500') ||
        errorString.contains('server error')) {
      return "Server error. Please try again later.";
    }
    return "Login failed. Please try again.";
  }
}