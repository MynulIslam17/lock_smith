import 'dart:async';

import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/my_jobs_model.dart';

class MyJobsController extends GetxController {
  // 1. Persistent storage for current view
  final List<JobModel> _allJobs = [];

  Timer? _searchDebounce;
  JobDataResponse? _jobDataResponse;
  bool _isLoading = false;
  String? _errorMessage;
  String? _currentStatus;

  String _searchQuery = "";
  bool _isMoreLoading = false;
  int _currentPage = 1;

  // Public getters
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // UI should use this list
  List<JobModel> get myJobs => _allJobs;

  bool get hasJobs => _allJobs.isNotEmpty;
  bool get isMoreLoading => _isMoreLoading;

  PaginationModel? get pagination => _jobDataResponse?.pagination;
  bool get hasMoreJobs => (pagination?.currentPage ?? 0) < (pagination?.totalPages ?? 0);

  void onSearchChanged(String query, String status) {
    _searchQuery = query;
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      fetchJobs(status);
    });
  }

  Future<void> fetchJobs(String status, {bool isLoadMore = false}) async {
    // Handle Loading/Pagination State
    if (isLoadMore) {
      if (_isMoreLoading || !hasMoreJobs) return;
      _isMoreLoading = true;
      _currentPage++;
    } else {
      _isLoading = true;
      _errorMessage = null;
      _currentPage = 1;
      _allJobs.clear(); // Clear for fresh search/tab
      _jobDataResponse = null;
    }

    _currentStatus = status;
    update();

    try {
      // Build dynamic URL with pagination
      String originalUrl = AppUrl.myJobs(status, search: _searchQuery);
      String separator = originalUrl.contains('?') ? '&' : '?';
      String paginatedUrl = "$originalUrl${separator}page=$_currentPage&limit=10";

      NetworkResponse response = await Get.find<NetworkCaller>().getRequest(url: paginatedUrl);

      if (_currentStatus != status) return;

      if (response.isSuccess && response.body != null) {
        // Store the new response object for metadata
        _jobDataResponse = JobDataResponse.fromJson(response.body!);

        if (_jobDataResponse != null) {
          // Append data to our persistent controller list
          _allJobs.addAll(_jobDataResponse!.results);
        }
        _errorMessage = null;
      } else {
        _errorMessage = response.errorMessage ?? "Failed to load jobs";
      }
    } catch (e) {
      if (_currentStatus != status) return;
      _errorMessage = 'Network error. Please try again.';
    } finally {
      if (_currentStatus == status) {
        _isLoading = false;
        _isMoreLoading = false;
        update();
      }
    }
  }

  void clearJobs() {
    _allJobs.clear();
    _jobDataResponse = null;
    _errorMessage = null;
    update();
  }

  void clearSearch() {
    _searchQuery = "";
    _currentPage = 1;
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    super.onClose();
  }
}