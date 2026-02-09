// models/jobs_response.dart


import '../core/utils/safe_parser.dart';

// ======================
// TOP-LEVEL RESPONSE
// ======================
class JobsResponse {
  final bool success;
  final int statusCode;
  final String message;
  final JobsData? data;

  JobsResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
  });

  factory JobsResponse.fromJson(Map<String, dynamic> json) {
    // Safe bool parsing (handles string "true"/"false" and nulls)
    bool _parseBool(dynamic value) {
      if (value == null) return false;
      if (value is bool) return value;
      if (value is String) {
        final trimmed = value.trim().toLowerCase();
        return trimmed == 'true' || trimmed == '1' || trimmed == 'yes';
      }
      return false;
    }

    return JobsResponse(
      success: _parseBool(json['success']),
      statusCode: ParserHelper.getInt(json['statusCode']),
      message: ParserHelper.getString(json['message']),
      data: json['data'] != null
          ? JobsData.fromJson(ParserHelper.getStringMap(json['data']))
          : null,
    );
  }
}

// ======================
// JOBS DATA CONTAINER
// ======================
class JobsData {
  final Pagination pagination;
  final List<Job> results;

  JobsData({
    required this.pagination,
    required this.results,
  });

  factory JobsData.fromJson(Map<String, dynamic> json) {
    return JobsData(
      pagination: json['pagination'] != null
          ? Pagination.fromJson(ParserHelper.getStringMap(json['pagination']))
          : const Pagination.empty(),
      results: _parseJobList(json['results']),
    );
  }

  static List<Job> _parseJobList(dynamic value) {
    if (value is! List) return [];
    return value
        .whereType<Map<String, dynamic>>()
        .map((e) => Job.fromJson(ParserHelper.getStringMap(e)))
        .toList();
  }
}

// ======================
// PAGINATION
// ======================
class Pagination {
  final int totalResults;
  final int currentPage;
  final int limit;
  final int totalPages;

  const Pagination({
    required this.totalResults,
    required this.currentPage,
    required this.limit,
    required this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      totalResults: ParserHelper.getInt(json['total_results']),
      currentPage: ParserHelper.getInt(json['current_page']),
      limit: ParserHelper.getInt(json['limit']),
      totalPages: ParserHelper.getInt(json['total_page']),
    );
  }

  const Pagination.empty()
      : totalResults = 0,
        currentPage = 1,
        limit = 10,
        totalPages = 0;
}

// ======================
// JOB MODEL (CRITICAL SAFETY LAYERS)
// ======================
class Job {
  final String id;
  final Company? company;
  final String location;
  final String description;
  final String vrn;
  final String vin;
  final String discovered; // Brand
  final String model;
  final String jobType;
  final String keyType;
  final String keySource;
  final DateTime? dateLine; // Parsed safely
  final String stockNo;
  final String purchaseOrderNo;
  final double offeredPrice;
  final List<dynamic> candidates; // Handles "condidates" typo
  final String status;
  final String paymentStatus;
  final List<dynamic> files;
  final List<dynamic> otherImages;
  final List<dynamic> uncompletedIssues;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String countDown; // "5d : 19h : 9m : 19s"
  final String postedAgo; // "Posted 25 days ago"

  Job({
    required this.id,
    this.company,
    required this.location,
    required this.vrn,
    required this.vin,
    required this.discovered,
    required this.model,
    required this.jobType,
    required this.keyType,
    required this.keySource,
    this.dateLine,
    required this.stockNo,
    required this.purchaseOrderNo,
    required this.offeredPrice,
    required this.candidates,
    required this.status,
    required this.paymentStatus,
    required this.files,
    required this.otherImages,
    required this.uncompletedIssues,
    this.createdAt,
    this.updatedAt,
    required this.countDown,
    required this.postedAgo,
    required this.description,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    // Handle common typos in API responses
    dynamic _getWithFallback(String primary, String fallback) {
      return json[primary] ?? json[fallback];
    }

    return Job(
      id: ParserHelper.getString(json['_id'], defaultValue: 'N/A'),
      company: json['company'] != null
          ? Company.fromJson(ParserHelper.getStringMap(json['company']))
          : null,
      location: ParserHelper.getString(json['location']),
      vrn: ParserHelper.getString(json['vrn']),
      vin: ParserHelper.getString(json['vin']),
      description: ParserHelper.getString(json['description'],),
      discovered: ParserHelper.getString(json['discovered'], defaultValue: 'Unknown'),
      model: ParserHelper.getString(json['model']),
      jobType: ParserHelper.getString(json['job_type']),
      keyType: ParserHelper.getString(json['key_type']),
      keySource: ParserHelper.getString(json['key_source']),
      dateLine: ParserHelper.getDate(json['date_line']), // Returns null on failure
      stockNo: ParserHelper.getString(json['stock_no']),
      purchaseOrderNo: ParserHelper.getString(json['purchase_order_no']),
      offeredPrice: ParserHelper.getDouble(json['offered_price']),
      // CRITICAL: Handle "condidates" typo + safe list parsing
      candidates: _parseSafeList(_getWithFallback('candidates', 'condidates')),
      status: ParserHelper.getString(json['status'], defaultValue: 'unknown'),
      paymentStatus: ParserHelper.getString(json['payment_status'], defaultValue: 'unknown'),
      files: _parseSafeList(json['files']),
      otherImages: _parseSafeList(json['other_image']), // Handles singular/plural
      uncompletedIssues: _parseSafeList(json['un_completed_issue']),
      createdAt: ParserHelper.getDate(json['created_at']),
      updatedAt: ParserHelper.getDate(json['updated_at']),
      countDown: ParserHelper.getString(json['count_down']),
      postedAgo: ParserHelper.getString(json['posted_ago']),
    );
  }

  static List<dynamic> _parseSafeList(dynamic value) {
    if (value is! List) return [];
    // Filter out nulls and invalid items
    return value.where((e) => e != null).toList();
  }
}

// ======================
// COMPANY MODEL
// ======================
class Company {
  final String id;
  final String email;
  final String role;
  final String profileUrl;
  final String company_name;

  Company({
    required this.id,
    required this.email,
    required this.role,
    required this.profileUrl,
    required this.company_name,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    String _sanitizeUrl(String url) {
      // Remove extra spaces and validate URL structure
      final trimmed = url.trim();
      if (trimmed.isEmpty || !trimmed.startsWith(RegExp(r'https?://'))) {
        return 'https://via.placeholder.com/150?text=No+Image';
      }
      return trimmed;
    }

    return Company(
      id: ParserHelper.getString(json['_id'], defaultValue: 'N/A'),
      company_name: ParserHelper.getString(json['company_name'], defaultValue: 'N/A'),
      email: ParserHelper.getString(json['email']),
      role: ParserHelper.getString(json['role']),
      profileUrl: _sanitizeUrl(ParserHelper.getString(
        json['profile_url'],
        defaultValue: 'https://via.placeholder.com/150?text=No+Image',
      )),
    );
  }
}