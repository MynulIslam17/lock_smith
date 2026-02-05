// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:lock_smith_car_service/data/models/auth/user_model.dart';
// import 'package:lock_smith_car_service/routes/app_pages.dart'; // Update to your actual route path
//
// class AuthController extends GetxController {
//   static const String _tokenKey = 'access-token';
//   static const String _userDataKey = 'user-model';
//   static const String _roleKey = 'role';
//
//   String? accessToken;
//   String? role;
//   UserModel? userModel;
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadUserData();
//   }
//
//   /// Saves user session data to local storage
//   Future<void> saveUserData({
//     required UserModel model,
//     required String token,
//   }) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_tokenKey, token);
//     await prefs.setString(_userDataKey, jsonEncode(model.toJson()));
//     await prefs.setString(_roleKey, model.role ?? '');
//
//     accessToken = token;
//     userModel = model;
//     role = model.role;
//
//     update(); // Notifies listeners that user state changed
//   }
//
//   /// Loads user session data from local storage on app start
//   Future<void> loadUserData() async {
//     final prefs = await SharedPreferences.getInstance();
//     accessToken = prefs.getString(_tokenKey);
//     role = prefs.getString(_roleKey);
//
//     final userJson = prefs.getString(_userDataKey);
//     if (userJson != null) {
//       userModel = UserModel.fromJson(jsonDecode(userJson));
//     }
//     update();
//   }
//
//   /// Clears local storage session
//   Future<void> clearUserData() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_tokenKey);
//     await prefs.remove(_userDataKey);
//     await prefs.remove(_roleKey);
//
//     accessToken = null;
//     userModel = null;
//     role = null;
//   }
//
//   /// Handles logout navigation and data cleanup
//   Future<void> logout() async {
//     // 1. Clear local data
//     await clearUserData();
//
//     // 2. Reset navigation and go to Sign In
//     // Using offAllNamed ensures the user cannot go back to protected screens
//     Get.offAllNamed(AppRoutes.signInScreen);
//   }
//
//   bool get isLoggedIn => accessToken != null;
// }