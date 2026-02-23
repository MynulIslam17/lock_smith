// controllers/job_payment_history_controller.dart
import 'dart:async';

import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';

import '../../../data/job_payment_history_model.dart';


class JobPaymentHistoryController extends GetxController {
  // ====== PRIVATE STATE VARIABLES ======
  Timer? _searchDebounce;
  JobPaymentHistoryResponse? _paymentHistoryResponse;
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = "";

  // ====== PUBLIC GETTERS ======
  JobPaymentHistoryResponse? get paymentHistoryResponse => _paymentHistoryResponse;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;



  // Search Logic
  void onSearchChanged(String query) {
    _searchQuery = query;

    // 1. Cancel the previous timer if the user is still typing
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();

    // 2. Start a new timer
    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      getPaymentHistory();
    });
  }

  // ====== FETCH PAYMENT HISTORY ======
  Future<bool> getPaymentHistory() async {
    _errorMessage = null;
    _paymentHistoryResponse = null;
    _isLoading = true;
    update(); // Trigger UI update for loading state

    try {
      final NetworkResponse response =
      await Get.find<NetworkCaller>().getRequest(url: AppUrl.getPaymentHistory());

      if (response.isSuccess && response.body != null) {
        _paymentHistoryResponse = JobPaymentHistoryResponse.fromJson(response.body!);
        _errorMessage = null;
        return true;
      } else {
        _errorMessage = response.errorMessage ?? "Failed to load payment history";
        return false;
      }
    } catch (e, stackTrace) {
      _errorMessage = 'Network error. Please try again.';

      return false;
    } finally {
      _isLoading = false;
      update(); // Always trigger UI update after operation
    }
  }

  // ====== CLEAR STATE (optional helper) ======
  void clearHistory() {
    _paymentHistoryResponse = null;
    _errorMessage = null;
    update();
  }

  void clearSearch() {
    _searchQuery = "";
  }

}