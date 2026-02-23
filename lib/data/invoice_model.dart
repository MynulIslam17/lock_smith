// payment_response_model.dart

import '../core/utils/safe_parser.dart';

class PaymentResponseModel {
  final bool success;
  final int statusCode;
  final String message;
  final PaymentData? data;

  PaymentResponseModel({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory PaymentResponseModel.fromJson(Map<String, dynamic> json) {
    return PaymentResponseModel(
      success: ParserHelper.getBool(json['success']),
      statusCode: ParserHelper.getInt(json['statusCode']),
      message: ParserHelper.getString(json['message']),
      data: json['data'] != null
          ? PaymentData.fromJson(ParserHelper.map(json['data']))
          : null,
    );
  }
}

class PaymentData {
  final String id;
  final PaymentSender? sender;
  final PaymentReceiver? receiver;
  final PaymentJob? job;
  final double adminVat;
  final double adminRate;
  final double mechanicVat;
  final double mechanicTotal;
  final double adminTotal;
  final double grandTotal;
  final String transactionId;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  PaymentData({
    required this.id,
    this.sender,
    this.receiver,
    this.job,
    required this.adminVat,
    required this.adminRate,
    required this.mechanicVat,
    required this.mechanicTotal,
    required this.adminTotal,
    required this.grandTotal,
    required this.transactionId,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentData.fromJson(Map<String, dynamic> json) {
    return PaymentData(
      id: ParserHelper.getString(json['_id']),
      sender: json['sender'] != null
          ? PaymentSender.fromJson(ParserHelper.map(json['sender']))
          : null,
      receiver: json['receiver'] != null
          ? PaymentReceiver.fromJson(ParserHelper.map(json['receiver']))
          : null,
      job: json['job'] != null
          ? PaymentJob.fromJson(ParserHelper.map(json['job']))
          : null,
      adminVat: ParserHelper.getDouble(json['admin_vat']),
      adminRate: ParserHelper.getDouble(json['admin_rate']),
      mechanicVat: ParserHelper.getDouble(json['mechanic_vat']),
      mechanicTotal: ParserHelper.getDouble(json['mechanic_total']),
      adminTotal: ParserHelper.getDouble(json['admin_total']),
      grandTotal: ParserHelper.getDouble(json['grand_total']),
      transactionId: ParserHelper.getString(json['transactionId']),
      status: ParserHelper.getString(json['status']),
      createdAt: ParserHelper.getDate(json['created_at']),
      updatedAt: ParserHelper.getDate(json['updated_at']),
    );
  }
}

class PaymentSender {
  final String id;
  final String email;
  final String companyName;

  PaymentSender({
    required this.id,
    required this.email,
    required this.companyName,
  });

  factory PaymentSender.fromJson(Map<String, dynamic> json) {
    return PaymentSender(
      id: ParserHelper.getString(json['_id']),
      email: ParserHelper.getString(json['email']),
      companyName: ParserHelper.getString(json['company_name']),
    );
  }
}

class PaymentReceiver {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String addressLine1;
  final String country;
  final String businessType;
  final String traderName;
  final double vatRate;
  final String location;

  PaymentReceiver({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.addressLine1,
    required this.country,
    required this.businessType,
    required this.traderName,
    required this.vatRate,
    required this.location,
  });

  factory PaymentReceiver.fromJson(Map<String, dynamic> json) {
    return PaymentReceiver(
      id: ParserHelper.getString(json['_id']),
      firstName: ParserHelper.getString(json['first_name']),
      lastName: ParserHelper.getString(json['last_name']),
      email: ParserHelper.getString(json['email']),
      addressLine1: ParserHelper.getString(json['address_line1']),
      country: ParserHelper.getString(json['country']),
      businessType: ParserHelper.getString(json['business_type']),
      traderName: ParserHelper.getString(json['trader_name']),
      vatRate: ParserHelper.getDouble(json['vat_rate']),
      location: ParserHelper.getString(json['location']),
    );
  }
}

class PaymentJob {
  final String id;
  final String vrn;
  final String vin;
  final String discovered;
  final String model;
  final String jobType;
  final String keyType;
  final DateTime? dateLine;
  final double offeredPrice;
  final DateTime? attendDate;

  PaymentJob({
    required this.id,
    required this.vrn,
    required this.vin,
    required this.discovered,
    required this.model,
    required this.jobType,
    required this.keyType,
    this.dateLine,
    required this.offeredPrice,
    this.attendDate,
  });

  factory PaymentJob.fromJson(Map<String, dynamic> json) {
    return PaymentJob(
      id: ParserHelper.getString(json['_id']),
      vrn: ParserHelper.getString(json['vrn']),
      vin: ParserHelper.getString(json['vin']),
      discovered: ParserHelper.getString(json['discovered']),
      model: ParserHelper.getString(json['model']),
      jobType: ParserHelper.getString(json['job_type']),
      keyType: ParserHelper.getString(json['key_type']),
      dateLine: ParserHelper.getDate(json['date_line']),
      offeredPrice: ParserHelper.getDouble(json['offered_price']),
      attendDate: ParserHelper.getDate(json['attend_date']),
    );
  }
}