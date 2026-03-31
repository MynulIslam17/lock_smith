// lib/presentation/controllers/jobs/all_jobs_controller.dart
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/all_jobs_model.dart';

import '../../../core/storage/auth_controller.dart';

class AllJobsController extends GetxController {
  // Persistent list used by the UI
  final List<Job> _allJobs = [];

  // Private state
  JobsResponse? _jobsResponse;
  bool _isLoading = false;
  bool _isMoreLoading = false;
  String? _errorMessage;
  int _currentPage = 1;

  // Public getters
  List<Job> get jobs => _allJobs;
  JobsResponse? get jobsResponse => _jobsResponse;
  bool get isLoading => _isLoading;
  bool get isMoreLoading => _isMoreLoading;
  String? get errorMessage => _errorMessage;
  bool get hasJobs => _allJobs.isNotEmpty;
  bool get hasMoreJobs =>
      (_jobsResponse?.data?.pagination?.currentPage ?? 0) <
          (_jobsResponse?.data?.pagination?.totalPages ?? 0);

  // ===========================================================
  // FETCH — supports initial load and pagination
  // ===========================================================
  Future<void> fetchAllJobs({
    String? status,
    String? date,
    bool isLoadMore = false,
  }) async {

    final token = Get.find<AuthController>().accessToken;
    if (token == null || token.isEmpty) return;
    // Guard: skip if already loading more or no more pages
    if (isLoadMore) {
      if (_isMoreLoading || !hasMoreJobs) return;
      _isMoreLoading = true;
      _currentPage++;
    } else {
      _isLoading = true;
      _errorMessage = null;
      _currentPage = 1;
      _allJobs.clear();
      _jobsResponse = null;
    }

    update();

    try {
      final baseUrl = AppUrl.myServices(status: status, date: date);
      final separator = baseUrl.contains('?') ? '&' : '?';
      final url = '$baseUrl${separator}page=$_currentPage&limit=10';

      // ✅ Controller only calls getRequest — no status codes here.
      final NetworkResponse response =
      await Get.find<NetworkCaller>().getRequest(url: url);

      if (response.isSuccess && response.body != null) {
        _jobsResponse = JobsResponse.fromJson(response.body!);
        _allJobs.addAll(_jobsResponse?.data?.results ?? []);
        _errorMessage = null;
      } else {
        // errorMessage is already human-readable from NetworkCaller
        _errorMessage = response.errorMessage;
      }
    } catch (e) {
      // This catch is a last-resort safety net.
      // NetworkCaller already converts all known exceptions internally.
      _errorMessage = 'An unexpected error occurred. Please try again.';
    } finally {
      _isLoading = false;
      _isMoreLoading = false;
      update();
    }
  }

  // ===========================================================
  // REFRESH — pull-to-refresh
  // ===========================================================
  Future<void> refreshJobs({String? status, String? date}) async {
    await fetchAllJobs(status: status, date: date, isLoadMore: false);
  }

  // ===========================================================
  // CLEAR — call when changing filters
  // ===========================================================
  void clearJobs() {
    _allJobs.clear();
    _jobsResponse = null;
    _errorMessage = null;
    _currentPage = 1;
    update();
  }
}