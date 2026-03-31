import 'dart:convert';
import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/bottom_nav_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/user_model.dart';
import '../../routes/app_routes.dart';

class AuthController extends GetxController {
  static const String _tokenKey = 'access-token';
  static const String _userDataKey = 'user-model';
  static const String _roleKey = 'role';

  String? accessToken;
  String? role;
  UserModel? userModel;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> saveUserData({
    required UserModel model,
    required String token,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userDataKey, jsonEncode(model.toJson()));
    await prefs.setString(_roleKey, model.role ?? '');

    accessToken = token;
    userModel = model;
    role = model.role;

    update();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    accessToken = prefs.getString(_tokenKey);
    role = prefs.getString(_roleKey);

    final userJson = prefs.getString(_userDataKey);
    if (userJson != null) {
      userModel = UserModel.fromJson(jsonDecode(userJson));
    }
    update();
  }

  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userDataKey);
    await prefs.remove(_roleKey);

    accessToken = null;
    userModel = null;
    role = null;
  }

  // Future<void> logout() async {
  //   await clearUserData();
  //   Get.offAllNamed(AppRoutes.login);
  //   Get.find<BottomNavController>().reset();
  //   update();
  //
  // }

  Future<void> logout() async {
    await clearUserData();

    Get.offAllNamed(AppRoutes.login);

    Get.find<BottomNavController>().reset();
  }

  bool get isLoggedIn => accessToken != null;
}