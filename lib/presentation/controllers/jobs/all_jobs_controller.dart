// lib/presentation/controllers/jobs/all_jobs_controller.dart
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/all_jobs_model.dart';

class AllJobsController extends GetxController {
  // ✅ 1. Persistent storage for current view
  final List<Job> _allJobs = [];

  // Private state variables
  JobsResponse? _jobsResponse;
  bool _isLoading = false;
  String? _errorMessage;

  // ✅ 2. Pagination State Variables
  bool _isMoreLoading = false;
  int _currentPage = 1;

  // Public getters (safe access)
  JobsResponse? get jobsResponse => _jobsResponse;

  // ✅ 3.  use this list for jobs list
  List<Job> get jobs => _allJobs;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasJobs => jobs.isNotEmpty;

  // ✅ 4. Pagination Getters
  bool get isMoreLoading => _isMoreLoading;
  // Note: Check your model if it's 'totalPages' or 'totalPage'
  bool get hasMoreJobs => (_jobsResponse?.data?.pagination?.currentPage ?? 0) < (_jobsResponse?.data?.pagination?.totalPages ?? 0);

  /// Fetch all jobs with optional filters
  /// ✅ Updated to support isLoadMore
  Future<void> fetchAllJobs({String? status, String? date, bool isLoadMore = false}) async {
    // ✅ 5. Handle Loading/Pagination Logic
    if (isLoadMore) {
      if (_isMoreLoading || !hasMoreJobs) return;
      _isMoreLoading = true;
      _currentPage++;
    } else {
      _isLoading = true;
      _errorMessage = null;
      _currentPage = 1;
      _allJobs.clear(); // Clear local list for fresh fetch
      _jobsResponse = null;
    }

    update(); // Notify UI about loading state

    try {
      /// Build URL with filters
      final baseUrl = AppUrl.myServices(status: status, date: date);

      // ✅ 6. Build dynamic URL with pagination
      String separator = baseUrl.contains('?') ? '&' : '?';
      final url = "$baseUrl${separator}page=$_currentPage&limit=1";

      // Make API call
      final NetworkResponse response = await Get.find<NetworkCaller>().getRequest(url: url);

      if (response.isSuccess && response.body != null) {
        _jobsResponse = JobsResponse.fromJson(response.body!);

        // ✅ 7. Store data in local list
        if (_jobsResponse?.data?.results != null) {
          _allJobs.addAll(_jobsResponse!.data!.results!);
        }

        // Clear error if successful
        _errorMessage = null;
      } else {
        // Handle API errors
        _errorMessage = response.errorMessage ?? 'Failed to load jobs';
      }
    } catch (e) {
      // Handle network/other errors
      _errorMessage = 'Network error. Please try again.';
    } finally {
      // ✅ 8. Reset loading flags
      _isLoading = false;
      _isMoreLoading = false;
      update(); // Notify UI that loading finished
    }
  }

  /// Refresh jobs (for pull-to-refresh)
  Future<void> refreshJobs({String? status, String? date}) async {
    await fetchAllJobs(status: status, date: date, isLoadMore: false);
  }

  /// Clear all data (useful when changing filters)
  void clearJobs() {
    _allJobs.clear();
    _jobsResponse = null;
    _errorMessage = null;
    _currentPage = 1;
    update();
  }
}