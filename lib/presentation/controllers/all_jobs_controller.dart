// lib/presentation/controllers/jobs/all_jobs_controller.dart
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/all_jobs_model.dart';

class AllJobsController extends GetxController {
  // Private state variables
  JobsResponse? _jobsResponse;
  bool _isLoading = false;
  String? _errorMessage;

  // Public getters (safe access)
  JobsResponse? get jobsResponse => _jobsResponse;
  List<Job> get jobs => _jobsResponse?.data?.results ?? [];
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasJobs => jobs.isNotEmpty;

  /// Fetch all jobs with optional filters
  /// - status: Job status filter (e.g., "active", "completed")
  /// - date: Date filter (format: "YYYY-MM-DD")
  Future<void> fetchAllJobs({String? status, String? date}) async {
    _isLoading = true;
    _errorMessage = null;
    update(); // Notify UI about loading state

    try {
      /// Build URL with filters
      final url = AppUrl.myServices(status: status, date: date);

      // Make API call
      final NetworkResponse response =
      await Get.find<NetworkCaller>().getRequest(url: url);

      if (response.isSuccess && response.body != null) {

        _jobsResponse = JobsResponse.fromJson(response.body!);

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
      _isLoading = false;
      update(); // Notify UI that loading finished
    }
  }

  /// Refresh jobs (for pull-to-refresh)
  Future<void> refreshJobs({String? status, String? date}) async {
    await fetchAllJobs(status: status, date: date);
  }

  /// Clear all data (useful when changing filters)
  void clearJobs() {
    _jobsResponse = null;
    _errorMessage = null;
    update();
  }
}