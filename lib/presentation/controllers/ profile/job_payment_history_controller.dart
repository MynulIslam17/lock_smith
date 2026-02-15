// controllers/job_payment_history_controller.dart
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';

import '../../../data/job_payment_history_model.dart';


class JobPaymentHistoryController extends GetxController {
  // ====== PRIVATE STATE VARIABLES ======
  JobPaymentHistoryResponse? _paymentHistoryResponse;
  bool _isLoading = false;
  String? _errorMessage;

  // ====== PUBLIC GETTERS ======
  JobPaymentHistoryResponse? get paymentHistoryResponse => _paymentHistoryResponse;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // ====== FETCH PAYMENT HISTORY ======
  Future<bool> getPaymentHistory() async {
    _errorMessage = null;
    _paymentHistoryResponse = null;
    _isLoading = true;
    update(); // Trigger UI update for loading state

    try {
      final NetworkResponse response =
      await Get.find<NetworkCaller>().getRequest(url: AppUrl.getPaymentHistory);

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
}