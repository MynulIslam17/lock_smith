// job_payment_history_model.dart


import '../../../core/utils/safe_parser.dart';

class JobPaymentHistoryResponse {
  final bool success;
  final int statusCode;
  final String message;
  final JobPaymentHistoryWrapper? data;

  JobPaymentHistoryResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory JobPaymentHistoryResponse.fromJson(Map<String, dynamic> json) {
    return JobPaymentHistoryResponse(
      success: ParserHelper.getBool(json['success']),
      statusCode: ParserHelper.getInt(json['statusCode']),
      message: ParserHelper.getString(json['message']),
      data: json['data'] != null
          ? JobPaymentHistoryWrapper.fromJson(ParserHelper.map(json['data']))
          : null,
    );
  }
}

class JobPaymentHistoryWrapper {
  final PaginationMeta meta;
  final List<PaymentHistoryItem> items;

  JobPaymentHistoryWrapper({
    required this.meta,
    required this.items,
  });

  factory JobPaymentHistoryWrapper.fromJson(Map<String, dynamic> json) {
    return JobPaymentHistoryWrapper(
      meta: PaginationMeta.fromJson(ParserHelper.map(json['meta'])),
      items: ParserHelper.getList(json['data']).map((item) {
        return PaymentHistoryItem.fromJson(ParserHelper.map(item));
      }).toList(),
    );
  }
}

class PaginationMeta {
  final int page;
  final int limit;
  final int total;
  final int totalPages;

  PaginationMeta({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      page: ParserHelper.getInt(json['page']),
      limit: ParserHelper.getInt(json['limit']),
      total: ParserHelper.getInt(json['total']),
      totalPages: ParserHelper.getInt(json['totalPages']),
    );
  }
}

class PaymentHistoryItem {
  final String id;
  final SenderInfo sender;
  final String receiverId;
  final JobInfo job;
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
  final int version; // __v field

  PaymentHistoryItem({
    required this.id,
    required this.sender,
    required this.receiverId,
    required this.job,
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
    required this.version,
  });

  factory PaymentHistoryItem.fromJson(Map<String, dynamic> json) {
    return PaymentHistoryItem(
      id: ParserHelper.getAnyString(json['_id']),
      sender: SenderInfo.fromJson(ParserHelper.map(json['sender'])),
      receiverId: ParserHelper.getAnyString(json['receiver']),
      job: JobInfo.fromJson(ParserHelper.map(json['job'])),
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
      version: ParserHelper.getInt(json['__v']),
    );
  }

  // Helper to format currency values (UK pounds)
  String get formattedMechanicTotal => '£${mechanicTotal.toStringAsFixed(2)}';
  String get formattedGrandTotal => '£${grandTotal.toStringAsFixed(2)}';
  String get formattedAdminFee => '£${adminTotal.toStringAsFixed(2)}';
}

class SenderInfo {
  final String id;
  final String email;
  final String companyName;
  final String companyLogo;

  SenderInfo({
    required this.id,
    required this.email,
    required this.companyName,
    required this.companyLogo,
  });

  factory SenderInfo.fromJson(Map<String, dynamic> json) {
    return SenderInfo(
      id: ParserHelper.getAnyString(json['_id']),
      email: ParserHelper.getString(json['email']),
      companyName: ParserHelper.getString(json['company_name']),
      companyLogo: ParserHelper.getString(json['company_logo']),
    );
  }
}

class JobInfo {
  final String id;
  final String vrn;
  final String vin;
  final String discovered; // Brand (e.g., "TOYOTA")
  final String model;
  final String jobType;
  final String keyType;
  final DateTime? dateLine;
  final double offeredPrice;
  final DateTime? attendDate;

  JobInfo({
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

  factory JobInfo.fromJson(Map<String, dynamic> json) {
    return JobInfo(
      id: ParserHelper.getAnyString(json['_id']),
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

  // Helper to format job details for display
  String get vehicleDisplay => '$discovered $model';
  String get formattedPrice => '£${offeredPrice.toStringAsFixed(2)}';
}