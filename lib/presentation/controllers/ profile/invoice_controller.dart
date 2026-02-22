import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';


import '../../../data/invoice_model.dart';

class InvoiceController extends GetxController {
  PaymentResponseModel? _paymentResponse;
  bool _isLoading = false;
  String? _errorMessage;

  PaymentResponseModel? get paymentResponse => _paymentResponse;
  PaymentData? get invoiceData => _paymentResponse?.data;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> getSingleInvoice(String id) async {
    _isLoading = true;
    _errorMessage = null;
    _paymentResponse = null;
    update();

    try {
      final NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
        url: AppUrl.getSingleInvoice(id),
      );

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          response.body != null) {

        // DEBUG: temporarily add this
        debugPrint('Raw body keys: ${response.body!.keys}');
        debugPrint('success value: ${response.body!['success']} type: ${response.body!['success'].runtimeType}');

        _paymentResponse = PaymentResponseModel.fromJson(response.body!);

        // Remove the success check OR fix it like this:
        if (_paymentResponse == null || _paymentResponse!.data == null) {
          _errorMessage = 'Failed to parse invoice data';
          return false;
        }

        _errorMessage = null;
        return true;
      } else {
        _errorMessage = response.errorMessage ?? 'Failed to load invoice';
        return false;
      }
    } catch (e, stack) {
      debugPrint('Invoice error: $e');
      debugPrint('Stack: $stack');
      _errorMessage = 'An unexpected error occurred';
      return false;
    } finally {
      _isLoading = false;
      update();
    }
  }

  void clearState() {
    _paymentResponse = null;
    _errorMessage = null;
    update();
  }
}