import 'dart:async';

import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/my_jobs_model.dart';

class MyJobsController extends GetxController {

  // Private state variables
  Timer? _searchDebounce;
  JobDataResponse? _jobDataResponse;
  bool _isLoading = false;
  String? _errorMessage;
  String? _currentStatus; ///this chack result  match with selected tabs
  String _searchQuery = "";

  // Public getters (safe access)
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  JobDataResponse? get jobDataResponse => _jobDataResponse;

  List<JobModel> get myJobs => _jobDataResponse?.results ?? [];

  bool get hasJobs =>myJobs.isNotEmpty;

  // Pagination info
  PaginationModel? get pagination => _jobDataResponse?.pagination;
  int get totalJobs => pagination?.totalResults ?? 0;
  bool get hasMoreJobs => (pagination?.currentPage ?? 0) < (pagination?.totalPages ?? 0);



// Search Logic
  void onSearchChanged(String query, String status) {
    _searchQuery = query;

    // 1. Cancel the previous timer if the user is still typing
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();

    // 2. Start a new timer
    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      fetchJobs(status); // This only runs after 500ms of no typing
    });
  }
  Future<void> fetchJobs(String status) async {
    _isLoading = true;
    _errorMessage = null;
    _jobDataResponse = null;
    _currentStatus=status;
    update();

    try {
      NetworkResponse response = await Get.find<NetworkCaller>()
          .getRequest(url: AppUrl.myJobs(status,search: _searchQuery));

      /// IGNORE stale responses from previous tabs
      if(_currentStatus!=status){
        return;
      }


      if (response.isSuccess && response.body != null) {
        _jobDataResponse = JobDataResponse.fromJson(response.body!);
        _errorMessage = null; // Clear error on success
      } else {
        // Handle API errors
        _errorMessage = response.errorMessage ?? "Failed to load jobs";
      }
    } catch (e, stackTrace) {
      if(_currentStatus!=status) return;

      //  Handle network/other errors with logging
      _errorMessage = 'Network error. Please try again.';
      print('Error fetching jobs: $e');
      print('Stack trace: $stackTrace');
    } finally {
      if(_currentStatus!=status) return;
      _isLoading = false;
      update(); // Notify UI that loading finished
    }
  }

  //   Clear data when needed
  void clearJobs() {
    _jobDataResponse = null;
    _errorMessage = null;
    update();
  }
  void clearSearch() {
    _searchQuery = "";
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    super.onClose();
  }

}