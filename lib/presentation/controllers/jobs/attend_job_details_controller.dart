
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/data/my_jobs_model.dart';

class JobDetailsController extends GetxController {
  // ✅ CACHED JOB: Passed from list screen (instant, partial data)
  JobModel? _cachedJob;

  // ✅ FRESH JOB: From single-job API (complete data with images)
  JobModel? _freshJob;

  bool _isLoading = false;
  String? _error;

  // Public API
  JobModel? get job => _freshJob ?? _cachedJob; // Fresh > cached
  bool get isLoading => _isLoading;
  String? get error => _error;
  JobModel? get cachedJob => _cachedJob; // Expose if needed

  /// 1. Set CACHED job from list screen (shows UI instantly)
  void setCachedJob(JobModel job) {
    _cachedJob = job;
    update();

    // 2. ALWAYS fetch fresh details to replace cached data
    fetchFreshDetails(job.id);
  }

  // 3. Fetch FRESH job details (replaces cached with complete data)
  Future<void> fetchFreshDetails(String jobId) async {
    _isLoading = true;
    _error = null;
    update();

    try {
      final NetworkResponse response= await Get.find<NetworkCaller>()
          .getRequest(url: AppUrl.getSingleJob(jobId));

      if (response.isSuccess && response.body != null) {
        // ✅ REPLACE with fresh API data (includes images when available)
        final jobData = response.body!["data"];
        _freshJob = JobModel.fromJson(jobData);
      } else {
        _error = response.errorMessage ?? "Failed to load full details";
      }
    } catch (e) {
      _error = "Network error. Showing cached data.";
      print('API failed for job $jobId: $e');

    } finally {
      _isLoading = false;
      update();
    }
  }

  void reset() {
    _cachedJob = null;
    _freshJob = null;
    _isLoading = false;
    _error = null;
    update();
  }



}