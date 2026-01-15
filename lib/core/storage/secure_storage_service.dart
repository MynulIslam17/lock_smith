// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import '../constants/app_constants.dart';
//
// abstract class SecureStorageService {
//   Future<void> write(String key, String value);
//   Future<String?> read(String key);
//   Future<void> delete(String key);
//   Future<void> deleteAll();
//   Future<bool> containsKey(String key);
//
//   // Auth specific methods
//   Future<void> saveAuthToken(String token);
//   Future<String?> getAuthToken();
//   Future<void> deleteAuthToken();
//   Future<void> saveUserId(String userId);
//   Future<String?> getUserId();
// }
//
// class SecureStorageServiceImpl implements SecureStorageService {
//   final FlutterSecureStorage _storage;
//
//   SecureStorageServiceImpl({FlutterSecureStorage? storage})
//       : _storage = storage ??
//             const FlutterSecureStorage(
//               aOptions: AndroidOptions(
//                 encryptedSharedPreferences: true,
//               ),
//               iOptions: IOSOptions(
//                 accessibility: KeychainAccessibility.first_unlock,
//               ),
//             );
//
//   @override
//   Future<void> write(String key, String value) async {
//     await _storage.write(key: key, value: value);
//   }
//
//   @override
//   Future<String?> read(String key) async {
//     return await _storage.read(key: key);
//   }
//
//   @override
//   Future<void> delete(String key) async {
//     await _storage.delete(key: key);
//   }
//
//   @override
//   Future<void> deleteAll() async {
//     await _storage.deleteAll();
//   }
//
//   @override
//   Future<bool> containsKey(String key) async {
//     return await _storage.containsKey(key: key);
//   }
//
//   @override
//   Future<void> saveAuthToken(String token) async {
//     await write(AppConstants.authTokenKey, token);
//   }
//
//   @override
//   Future<String?> getAuthToken() async {
//     return await read(AppConstants.authTokenKey);
//   }
//
//   @override
//   Future<void> deleteAuthToken() async {
//     await delete(AppConstants.authTokenKey);
//   }
//
//   @override
//   Future<void> saveUserId(String userId) async {
//     await write(AppConstants.userIdKey, userId);
//   }
//
//   @override
//   Future<String?> getUserId() async {
//     return await read(AppConstants.userIdKey);
//   }
// }
