// lib/core/utils/pagination_helper.dart
class PaginationHelper {
  final int totalResults;
  final int currentPage;
  final int itemsPerPage;
  final int totalPages;

  // Constructor with safe defaults (won't crash if values are missing)
  PaginationHelper({
    this.totalResults = 0,
    this.currentPage = 1,
    this.itemsPerPage = 10,
    this.totalPages = 0,
  });

  // ✅ Factory method: Create from API response map (safe parsing)
  factory PaginationHelper.fromMap(Map<String, dynamic> map) {
    return PaginationHelper(
      totalResults: _safeInt(map['total_results']) ?? 0,
      currentPage: _safeInt(map['current_page']) ?? 1,
      itemsPerPage: _safeInt(map['limit']) ?? 10,
      totalPages: _safeInt(map['total_page']) ?? 0,
    );
  }

  // 🔍 Helper: Check if we can load next page
  bool get hasNextPage => currentPage < totalPages;

  // 🔙 Helper: Check if we can go to previous page
  bool get hasPreviousPage => currentPage > 1;

  // ➡️ Get next page number (safe)
  int get nextPage => hasNextPage ? currentPage + 1 : currentPage;

  // ⬅️ Get previous page number (safe)
  int get previousPage => hasPreviousPage ? currentPage - 1 : currentPage;

  // 📊 Get range of visible items (e.g., "1-10 of 100")
  String get itemCountText {
    if (totalResults == 0) return "0 items";

    final start = (currentPage - 1) * itemsPerPage + 1;
    final end = currentPage * itemsPerPage;
    final displayEnd = end > totalResults ? totalResults : end;

    return "$start-${displayEnd} of $totalResults items";
  }

  // 🔒 Private helper: Safe integer parsing
  static int? _safeInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) {
      try {
        return int.parse(value.trim());
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}