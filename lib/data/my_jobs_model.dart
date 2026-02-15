

// Main response model
import '../core/utils/safe_parser.dart';

class JobDataResponse {
  final PaginationModel pagination;
  final List<JobModel> results;

  JobDataResponse({
    required this.pagination,
    required this.results,
  });

  factory JobDataResponse.fromJson(Map<String, dynamic> json) {
    final data = ParserHelper.map(json['data']);
    final resultsList = data['results'] as List? ?? [];

    return JobDataResponse(
      pagination: PaginationModel.fromJson(ParserHelper.map(data['pagination'])),
      results: resultsList
          .whereType<Map<String, dynamic>>()
          .map((item) => JobModel.fromJson(item))
          .toList(),
    );
  }
}

// Pagination info
class PaginationModel {
  final int totalResults;
  final int currentPage;
  final int limit;
  final int totalPages;

  PaginationModel({
    required this.totalResults,
    required this.currentPage,
    required this.limit,
    required this.totalPages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      totalResults: ParserHelper.getInt(json['total_results']),
      currentPage: ParserHelper.getInt(json['current_page']),
      limit: ParserHelper.getInt(json['limit']),
      totalPages: ParserHelper.getInt(json['total_page']),
    );
  }
}

// // Single job item
// class JobModel {
//   final String id;
//   final String companyName;
//   final String? profileUrl;
//   final String location;
//   final String vrn;
//   final String make; // from "discovered"
//   final String model;
//   final DateTime attendDate;
//   final DateTime deadlineDate;
//   final String countDown;
//   final String postedAgo;
//   final int offeredPrice;
//   final List<UncompletedIssueModel> uncompletedIssues;
//
//   // Optional fields (may be missing in some job statuses)
//   final String? assigneeMechanicId;
//   final String? invoiceId;
//   final String? backVehicleImage;
//   final String? frontVehicleImage;
//   final String? interiorVehicleImage;
//   final String? purchaseOrderNo;
//   final String? stockNo;
//   final String? keyType;
//   final String? keySource;
//   final String? jobType;
//   final String? vin;
//   final String? description;
//   final String status;
//   final String paymentStatus;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//
//   JobModel({
//     required this.id,
//     required this.companyName,
//     this.profileUrl,
//     required this.location,
//     required this.vrn,
//     required this.make,
//     required this.model,
//     required this.attendDate,
//     required this.deadlineDate,
//     required this.countDown,
//     required this.offeredPrice,
//     required this.uncompletedIssues,
//     this.assigneeMechanicId,
//     this.invoiceId,
//     this.backVehicleImage,
//     this.frontVehicleImage,
//     this.interiorVehicleImage,
//     this.purchaseOrderNo,
//     this.stockNo,
//     this.keyType,
//     this.keySource,
//     this.jobType,
//     this.vin,
//     this.description,
//     required this.status,
//     required this.paymentStatus,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.postedAgo,
//   });
//
//   factory JobModel.fromJson(Map<String, dynamic> json) {
//     // Safely get company object (handles missing/invalid company)
//     final company = ParserHelper.map(json['company']);
//
//     // ✅ CORRECT: Get profileUrl from company['company_logo']
//     final String profileLogo = ParserHelper.getString(company['company_logo']);
//     final String? safeProfileUrl = profileLogo.isEmpty ? null : profileLogo;
//
//     // Parse uncompleted issues (field may not exist → empty list)
//     final issuesList = json['un_completed_issue'] as List? ?? [];
//     final uncompletedIssues = issuesList
//         .whereType<Map<String, dynamic>>()
//         .map((issueJson) => UncompletedIssueModel.fromJson(issueJson))
//         .toList();
//
//     // Safe date parsing with fallbacks
//     final attendDate = ParserHelper.getDate(json['attend_date'])
//         ?? ParserHelper.getDate(json['created_at'])
//         ?? DateTime.now();
//
//     final deadlineDate = ParserHelper.getDate(json['date_line'])
//         ?? DateTime.now();
//
//
//     return JobModel(
//       id: ParserHelper.getString(json['_id']),
//       companyName: ParserHelper.getString(company['company_name']),
//       profileUrl: safeProfileUrl, // ✅ Simple and safe
//       location: ParserHelper.getString(json['location']),
//       vrn: ParserHelper.getString(json['vrn']),
//       make: ParserHelper.getString(json['discovered']),
//       model: ParserHelper.getString(json['model']),
//       attendDate: attendDate,
//       deadlineDate: deadlineDate,
//       countDown: ParserHelper.getString(json['count_down']),
//       postedAgo: ParserHelper.getString(json['posted_ago']),
//       offeredPrice: ParserHelper.getInt(json['offered_price']),
//       uncompletedIssues: uncompletedIssues,
//
//       // Optional fields - simple safe parsing
//       assigneeMechanicId: _getOptionalString(json['assignee_mechanic']),
//       invoiceId: _getOptionalString(json['invoice_id']),
//       backVehicleImage: _getOptionalString(json['back_vehicle_image']),
//       frontVehicleImage: _getOptionalString(json['front_vehicle_image']),
//       interiorVehicleImage: _getOptionalString(json['interior_vehicle_image']),
//       purchaseOrderNo: _getOptionalString(json['purchase_order_no']),
//       stockNo: _getOptionalString(json['stock_no']),
//       keyType: _getOptionalString(json['key_type']),
//       keySource: _getOptionalString(json['key_source']),
//       jobType: _getOptionalString(json['job_type']),
//       vin: _getOptionalString(json['vin']),
//       description: _getOptionalString(json['description']),
//
//       status: ParserHelper.getString(json['status']),
//       paymentStatus: ParserHelper.getString(json['payment_status']),
//       createdAt: ParserHelper.getDate(json['created_at']) ?? DateTime.now(),
//       updatedAt: ParserHelper.getDate(json['updated_at']) ?? DateTime.now(),
//     );
//   }
//
//   // Simple helper to convert empty strings to null
//   static String? _getOptionalString(dynamic value) {
//     final str = ParserHelper.getString(value);
//     return str.isEmpty ? null : str;
//   }
// }
//
// // Uncompleted issue (only needs when incompleted)
// class UncompletedIssueModel {
//   final String issueType;
//
//   UncompletedIssueModel({required this.issueType});
//
//   factory UncompletedIssueModel.fromJson(Map<String, dynamic> json) {
//     return UncompletedIssueModel(
//       issueType: ParserHelper.getString(json['issue_type']),
//     );
//   }
// }



class JobModel {
  final String id;
  final String companyName;
  final String? profileUrl;
  final String location;
  final String vrn;
  final String make;
  final String model;
  final DateTime attendDate;
  final DateTime deadlineDate;
  final String countDown;
  final String postedAgo;
  final int offeredPrice;/// this is the price of quatation winner
  final int quatationPrice;/// this is my given quatation
  final List<UncompletedIssueModel> uncompletedIssues;

  // Optional fields
  final String? assigneeMechanicId;
  final String? invoiceId;
  final String? backVehicleImage;
  final String? frontVehicleImage;
  final String? interiorVehicleImage;
  final String? keyImage;
  final String? otherImage;
  final String? purchaseOrderNo;
  final String? stockNo;
  final String? keyType;
  final String? keySource;
  final String? jobType;
  final String? vin;
  final String? description;
  final String status;
  final String paymentStatus;
  final DateTime createdAt;
  final DateTime updatedAt;

  JobModel({
    required this.id,
    required this.companyName,
    this.profileUrl,
    required this.location,
    required this.vrn,
    required this.make,
    required this.model,
    required this.attendDate,
    required this.deadlineDate,
    required this.countDown,
    required this.postedAgo,
    required this.offeredPrice,
    required this.quatationPrice,
    required this.uncompletedIssues,
    this.assigneeMechanicId,
    this.invoiceId,
    this.backVehicleImage,
    this.frontVehicleImage,
    this.interiorVehicleImage,
    this.keyImage,
    this.otherImage,
    this.purchaseOrderNo,
    this.stockNo,
    this.keyType,
    this.keySource,
    this.jobType,
    this.vin,
    this.description,
    required this.status,
    required this.paymentStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    // === COMPANY (safe nested access) ===
    final company = ParserHelper.map(json['company']);
    final companyName = ParserHelper.getString(company['company_name']);
    final profileUrl = _getOptionalString(company['company_logo']);

    // === ASSIGNEE MECHANIC ID (safe parsing for string OR object) ===
    String? assigneeMechanicId;
    final assignee = json['assignee_mechanic'];
    if (assignee is String) {
      assigneeMechanicId = assignee;
    } else if (assignee is Map<String, dynamic>) {
      assigneeMechanicId = _getOptionalString(assignee['_id']);
    }

    // === DATES ===
    final attendDate = ParserHelper.getDate(json['attend_date'])?? DateTime.now();

    final deadlineDate = ParserHelper.getDate(json['date_line']) ?? DateTime.now();
    final createdAt = ParserHelper.getDate(json['created_at']) ?? DateTime.now();
    final updatedAt = ParserHelper.getDate(json['updated_at']) ?? DateTime.now();

    // === UNCOMPLETED ISSUES ===
    final issuesList = json['un_completed_issue'] as List? ?? [];
    final uncompletedIssues = issuesList
        .whereType<Map<String, dynamic>>()
        .map((issueJson) => UncompletedIssueModel.fromJson(issueJson))
        .toList();

    // === BUILD MODEL ===
    return JobModel(
      id: ParserHelper.getString(json['_id']),
      companyName: companyName,
      profileUrl: profileUrl,
      location: ParserHelper.getString(json['location']),
      vrn: ParserHelper.getString(json['vrn']),
      make: ParserHelper.getString(json['discovered']),
      model: ParserHelper.getString(json['model']),
      attendDate: attendDate,
      deadlineDate: deadlineDate,
      countDown: ParserHelper.getString(json['count_down']),
      postedAgo: ParserHelper.getString(json['posted_ago']),
      offeredPrice: ParserHelper.getInt(json['offered_price']),
      quatationPrice: ParserHelper.getInt(json["quatation_price"]),
      uncompletedIssues: uncompletedIssues,

      // Optional fields
      assigneeMechanicId: assigneeMechanicId,
      invoiceId: _getOptionalString(json['invoice_id']),
      backVehicleImage: _getOptionalString(json['back_vehicle_image']),
      frontVehicleImage: _getOptionalString(json['front_vehicle_image']),
      interiorVehicleImage: _getOptionalString(json['interior_vehicle_image']),
      keyImage: _getOptionalString(json['key_image']),
      otherImage: _getOptionalString(json['other_image']),
      purchaseOrderNo: _getOptionalString(json['purchase_order_no']),
      stockNo: _getOptionalString(json['stock_no']),
      keyType: _getOptionalString(json['key_type']),
      keySource: _getOptionalString(json['key_source']),
      jobType: _getOptionalString(json['job_type']),
      vin: _getOptionalString(json['vin']),
      description: ParserHelper.getString(json['description']),
      status: ParserHelper.getString(json['status']),
      paymentStatus: ParserHelper.getString(json['payment_status']),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Helper: Convert empty strings to null (for optional fields)
  static String? _getOptionalString(dynamic value) {
    final str = ParserHelper.getString(value);
    return str.isEmpty ? null : str;
  }
}

// --- UncompletedIssueModel ---
class UncompletedIssueModel {
  final String issueType;

  UncompletedIssueModel({required this.issueType});

  factory UncompletedIssueModel.fromJson(Map<String, dynamic> json) {
    return UncompletedIssueModel(
      issueType: ParserHelper.getString(json['issue_type']),
    );
  }
}