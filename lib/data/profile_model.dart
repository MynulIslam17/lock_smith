// profile_response_model.dart
import '../core/utils/safe_parser.dart';


class ProfileResponse {
  final bool success;
  final int statusCode;
  final String message;
  final UserProfile data;

  ProfileResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      success: ParserHelper.getBool(json['success']),
      statusCode: ParserHelper.getInt(json['statusCode']),
      message: ParserHelper.getString(json['message']),
      data: UserProfile.fromJson(ParserHelper.map(json['data'])),
    );
  }
}

class UserProfile {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final List<dynamic> staffList;
  final bool isUpdatedProfile;
  final LicenseImages license;
  final List<dynamic> employees;
  final String? dateOfBirth;
  final String addressLine1;
  final String addressLine2;
  final String addressLine3;
  final String city;
  final String state;
  final String country;
  final String postalCode;
  final bool isVerified;
  final bool isDeleted;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int version; // __v field
  final String profileUrl;
  final String businessType;
  final String phoneNumber;
  final String traderName;
  final double vatRate;
  final String workExperience;
  final String workVehicle;
  final String location;
  final PaymentInfo? paymentInfo;

  UserProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.staffList,
    required this.isUpdatedProfile,
    required this.license,
    required this.employees,
    this.dateOfBirth,
    required this.addressLine1,
    required this.addressLine2,
    required this.addressLine3,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
    required this.isVerified,
    required this.isDeleted,
    required this.status,
    this.createdAt,
    this.updatedAt,
    required this.version,
    required this.profileUrl,
    required this.businessType,
    required this.phoneNumber,
    required this.traderName,
    required this.vatRate,
    required this.workExperience,
    required this.workVehicle,
    required this.location,
    this.paymentInfo,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: ParserHelper.getAnyString(json['_id']),
      firstName: ParserHelper.getString(json['first_name']),
      lastName: ParserHelper.getString(json['last_name']),
      email: ParserHelper.getString(json['email']),
      role: ParserHelper.getString(json['role']),
      staffList: ParserHelper.getList(json['staff_list']),
      isUpdatedProfile: ParserHelper.getBool(json['is_updated_profile']),
      license: LicenseImages.fromJson(ParserHelper.map(json['license'])),
      employees: ParserHelper.getList(json['employees']),
      dateOfBirth: ParserHelper.getString(json['date_of_birth']),
      addressLine1: ParserHelper.getString(json['address_line1']),
      addressLine2: ParserHelper.getString(json['address_line2']),
      addressLine3: ParserHelper.getString(json['address_line3']),
      city: ParserHelper.getString(json['city']),
      state: ParserHelper.getString(json['state']),
      country: ParserHelper.getString(json['country']),
      postalCode: ParserHelper.getString(json['postal_code']),
      isVerified: ParserHelper.getBool(json['is_verified']),
      isDeleted: ParserHelper.getBool(json['is_deleted']),
      status: ParserHelper.getString(json['status']),
      createdAt: ParserHelper.getDate(json['created_at']),
      updatedAt: ParserHelper.getDate(json['updated_at']),
      version: ParserHelper.getInt(json['__v']),
      profileUrl: ParserHelper.getString(json['profile_url']),
      businessType: ParserHelper.getString(json['business_type']),
      phoneNumber: ParserHelper.getString(json['phone_number']),
      traderName: ParserHelper.getString(json['trader_name']),
      vatRate: ParserHelper.getDouble(json['vat_rate']),
      workExperience: ParserHelper.getString(json['work_experience']),
      workVehicle: ParserHelper.getString(json['work_vehicle']),
      location: ParserHelper.getString(json['location']),
      paymentInfo: json['paymentInfo'] != null
          ? PaymentInfo.fromJson(ParserHelper.map(json['paymentInfo']))
          : null,
    );
  }
}

class LicenseImages {
  final String frontImage;
  final String backImage;

  LicenseImages({
    required this.frontImage,
    required this.backImage,
  });

  factory LicenseImages.fromJson(Map<String, dynamic> json) {
    return LicenseImages(
      frontImage: ParserHelper.getString(json['front_image']),
      backImage: ParserHelper.getString(json['back_image']),
    );
  }
}

class PaymentInfo {
  final String id;
  final String userId;
  final String accountName;
  final String accountNumber; // Stored as String to preserve full precision
  final String bankCode;      // Stored as String for consistency
  final String bankName;
  final int version; // __v field

  PaymentInfo({
    required this.id,
    required this.userId,
    required this.accountName,
    required this.accountNumber,
    required this.bankCode,
    required this.bankName,
    required this.version,
  });

  factory PaymentInfo.fromJson(Map<String, dynamic> json) {
    return PaymentInfo(
      id: ParserHelper.getAnyString(json['_id']),
      userId: ParserHelper.getAnyString(json['user']),
      accountName: ParserHelper.getString(json['account_name']),
      accountNumber: ParserHelper.getAnyString(json['account_number']),
      bankCode: ParserHelper.getAnyString(json['bank_code']),
      bankName: ParserHelper.getString(json['bank_name']),
      version: ParserHelper.getInt(json['__v']),
    );
  }
}