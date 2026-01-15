// import 'dart:convert';
//
// import '../constants/app_constants.dart';
// import '../errors/exceptions.dart';
//
// class ApiClient {
//   final http.Client client;
//   final String baseUrl;
//
//   ApiClient({
//     required this.client,
//     this.baseUrl = AppConstants.baseUrl,
//   });
//
//   Future<Map<String, String>> _getHeaders() async {
//     return {
//       'Content-Type': 'application/json',
//       'Accept': 'application/json',
//     };
//   }
//
//   Future<dynamic> get(String endpoint) async {
//     try {
//       final headers = await _getHeaders();
//       final response = await client.get(
//         Uri.parse('$baseUrl$endpoint'),
//         headers: headers,
//       );
//       return _handleResponse(response);
//     } catch (e) {
//       throw ServerException(message: e.toString());
//     }
//   }
//
//   Future<dynamic> post(String endpoint, {Map<String, dynamic>? body}) async {
//     try {
//       final headers = await _getHeaders();
//       final response = await client.post(
//         Uri.parse('$baseUrl$endpoint'),
//         headers: headers,
//         body: body != null ? jsonEncode(body) : null,
//       );
//       return _handleResponse(response);
//     } catch (e) {
//       throw ServerException(message: e.toString());
//     }
//   }
//
//   Future<dynamic> put(String endpoint, {Map<String, dynamic>? body}) async {
//     try {
//       final headers = await _getHeaders();
//       final response = await client.put(
//         Uri.parse('$baseUrl$endpoint'),
//         headers: headers,
//         body: body != null ? jsonEncode(body) : null,
//       );
//       return _handleResponse(response);
//     } catch (e) {
//       throw ServerException(message: e.toString());
//     }
//   }
//
//   Future<dynamic> delete(String endpoint) async {
//     try {
//       final headers = await _getHeaders();
//       final response = await client.delete(
//         Uri.parse('$baseUrl$endpoint'),
//         headers: headers,
//       );
//       return _handleResponse(response);
//     } catch (e) {
//       throw ServerException(message: e.toString());
//     }
//   }
//
//   dynamic _handleResponse(http.Response response) {
//     switch (response.statusCode) {
//       case 200:
//       case 201:
//         return jsonDecode(response.body);
//       case 400:
//         throw const ServerException(message: 'Bad request', statusCode: 400);
//       case 401:
//         throw const AuthException(message: 'Unauthorized');
//       case 403:
//         throw const AuthException(message: 'Forbidden');
//       case 404:
//         throw const NotFoundException();
//       case 500:
//         throw const ServerException(message: 'Internal server error', statusCode: 500);
//       default:
//         throw ServerException(
//           message: 'Unknown error occurred',
//           statusCode: response.statusCode,
//         );
//     }
//   }
// }
