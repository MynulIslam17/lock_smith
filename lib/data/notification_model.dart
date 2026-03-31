

import '../core/utils/safe_parser.dart';

class NotificationResponse {
  final bool success;
  final int statusCode;
  final String message;
  final NotificationData data;

  NotificationResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    return NotificationResponse(
      success: ParserHelper.getBool(json['success']),
      statusCode: ParserHelper.getInt(json['statusCode']),
      message: ParserHelper.getString(json['message']),
      data: NotificationData.fromJson(ParserHelper.map(json['data'])),
    );
  }
}

// ================= DATA =================

class NotificationData {
  final Pagination pagination;
  final List<NotificationItem> results;

  NotificationData({
    required this.pagination,
    required this.results,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      pagination: Pagination.fromJson(ParserHelper.map(json['pagination'])),
      results: ParserHelper.getList(json['results'])
          .map((e) => NotificationItem.fromJson(ParserHelper.map(e)))
          .toList(),
    );
  }
}

// ================= PAGINATION =================

class Pagination {
  final int totalResult;
  final int currentPage;
  final int limit;
  final int totalPage;

  Pagination({
    required this.totalResult,
    required this.currentPage,
    required this.limit,
    required this.totalPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      totalResult: ParserHelper.getInt(json['total_result']),
      currentPage: ParserHelper.getInt(json['current_page']),
      limit: ParserHelper.getInt(json['limit']),
      totalPage: ParserHelper.getInt(json['total_page']),
    );
  }
}

// ================= NOTIFICATION ITEM =================

class NotificationItem {
  final String id;
  final String title;
  final String description;
  final DateTime? createdAt;
  final bool isRead;
  final String published;
  final Sender sender;

  NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.isRead,
    required this.published,
    required this.sender,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: ParserHelper.getAnyString(json['id']),
      title: ParserHelper.getString(json['title']),
      description: ParserHelper.getString(json['description']),
      createdAt: ParserHelper.getDate(json['created_at']),
      isRead: ParserHelper.getBool(json['is_read']),
      published: ParserHelper.getString(json['published']),
      sender: Sender.fromJson(ParserHelper.map(json['sender'])),
    );
  }
}

// ================= SENDER =================

class Sender {
  final String id;
  final String name;
  final String profileUrl;

  Sender({
    required this.id,
    required this.name,
    required this.profileUrl,
  });

  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: ParserHelper.getAnyString(json['id']),
      name: ParserHelper.getString(json['name']),
      profileUrl: ParserHelper.getString(json['profile_url']),
    );
  }
}