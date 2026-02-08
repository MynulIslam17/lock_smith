

import '../core/utils/safe_parser.dart';


class LoginResponse {
  final UserModel user;
  final String token;

  LoginResponse({
    required this.user,
    required this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final data = ParserHelper.getStringMap(json['data']);
    return LoginResponse(
      user: UserModel.fromJson(ParserHelper.getStringMap(data['results'])),
      token: ParserHelper.getString(data['token']),
    );
  }
}



class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final String phoneNumber;
  final String addressLine1;
  final String addressLine2;
  final String addressLine3;
  final String status;
  final String profileUrl;
  final License license;
  final int vatRate;
  final String workExperience;
  final String workVehicle;
  final String city;
  final String state;
  final String country;
  final String postalCode;
  final String? token; // ✅ Added token field (nullable)

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.phoneNumber,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
    required this.status,
    required this.profileUrl,
    required this.license,
    required this.vatRate,
    required this.workExperience,
    required this.workVehicle,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
    this.token, // Nullable token
  });

  /// Parses ONLY the 'results' part of the response (user details without token)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: ParserHelper.getString(json['id']),
      firstName: ParserHelper.getString(json['first_name']),
      lastName: ParserHelper.getString(json['last_name']),
      email: ParserHelper.getString(json['email']),
      role: ParserHelper.getString(json['role']),
      phoneNumber: ParserHelper.getString(json['phone_number']),
      addressLine1: ParserHelper.getString(json['address_line1']),
      addressLine2: ParserHelper.getString(json['address_line2']),
      addressLine3: ParserHelper.getString(json['address_line3']),
      status: ParserHelper.getString(json['status']),
      profileUrl: ParserHelper.getString(json['profile_url']),
      license: License.fromJson(ParserHelper.getStringMap(json['license'])),
      vatRate: ParserHelper.getInt(json['vat_rate']),
      workExperience: ParserHelper.getString(json['work_experience']),
      workVehicle: ParserHelper.getString(json['work_vehicle']),
      city: ParserHelper.getString(json['city']),
      state: ParserHelper.getString(json['state']),
      country: ParserHelper.getString(json['country']),
      postalCode: ParserHelper.getString(json['postal_code']),
      token: null, // Token not in 'results' – set later
    );
  }

  /// Create a new instance with updated token (immutable pattern)
  UserModel copyWith({String? token}) {
    return UserModel(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      role: role,
      phoneNumber: phoneNumber,
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      addressLine3: addressLine3,
      status: status,
      profileUrl: profileUrl,
      license: license,
      vatRate: vatRate,
      workExperience: workExperience,
      workVehicle: workVehicle,
      city: city,
      state: state,
      country: country,
      postalCode: postalCode,
      token: token ?? this.token,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'role': role,
      'phone_number': phoneNumber,
      'address_line1': addressLine1,
      'address_line2': addressLine2,
      'address_line3': addressLine3,
      'status': status,
      'profile_url': profileUrl,
      'license': license.toJson(),
      'vat_rate': vatRate,
      'work_experience': workExperience,
      'work_vehicle': workVehicle,
      'city': city,
      'state': state,
      'country': country,
      'postal_code': postalCode,
      if (token != null) 'token': token, // Optional in serialization
    };
  }
}

class License {
  final String backImage;
  final String frontImage;

  License({required this.backImage, required this.frontImage});

  factory License.fromJson(Map<String, dynamic> json) {
    return License(
      backImage: ParserHelper.getString(json['back_image']),
      frontImage: ParserHelper.getString(json['front_image']),
    );
  }

  Map<String, dynamic> toJson() => {
    'back_image': backImage,
    'front_image': frontImage,
  };
}