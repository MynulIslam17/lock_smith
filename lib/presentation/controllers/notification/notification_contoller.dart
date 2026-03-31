import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/network/network_caller.dart';
import 'package:lock_smith_car_service/core/network/network_response.dart';
import 'package:lock_smith_car_service/data/notification_model.dart';
import '../../../../core/storage/auth_controller.dart';

class NotificationController extends GetxController {
  // Persistent list
  final List<NotificationItem> _notifications = [];

  // Private state
  NotificationResponse? _notificationResponse;
  bool _isLoading = false;
  bool _isMoreLoading = false;
  String? _errorMessage;
  int _currentPage = 1;
  final int _limit = 10;

  // Public getters
  List<NotificationItem> get notifications => _notifications;
  NotificationResponse? get notificationResponse => _notificationResponse;
  bool get isLoading => _isLoading;
  bool get isMoreLoading => _isMoreLoading;
  String? get errorMessage => _errorMessage;
  bool get hasNotifications => _notifications.isNotEmpty;
  bool get hasMoreNotifications =>
      (_notificationResponse?.data.pagination.currentPage ?? 0) <
          (_notificationResponse?.data.pagination.totalPage ?? 0);

  // ===========================================================
  // FETCH — supports initial load and pagination
  // ===========================================================
  Future<void> fetchNotifications({bool isLoadMore = false}) async {
    final token = Get.find<AuthController>().accessToken;
    if (token == null || token.isEmpty) return;

    if (isLoadMore) {
      if (_isMoreLoading || !hasMoreNotifications) return;
      _isMoreLoading = true;
      _currentPage++;
    } else {
      _isLoading = true;
      _errorMessage = null;
      _currentPage = 1;
      _notifications.clear();
      _notificationResponse = null;
    }

    update();

    try {
      final url = "${AppUrl.notification}?page=$_currentPage&limit=$_limit";

      final NetworkResponse response =
      await Get.find<NetworkCaller>().getRequest(url: url);

      if (response.isSuccess && response.body != null) {
        final fetchedData = NotificationResponse.fromJson(response.body!);
        _notificationResponse = fetchedData;

        if (isLoadMore) {
          _notifications.addAll(fetchedData.data.results);
        } else {
          _notifications.clear();
          _notifications.addAll(fetchedData.data.results);
        }

        _errorMessage = null;
      } else {
        _errorMessage = response.errorMessage;
      }
    } catch (e) {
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
  Future<void> refreshNotifications() async {
    await fetchNotifications(isLoadMore: false);
  }

  // ===========================================================
  // CLEAR — call when needed
  // ===========================================================
  void clearNotifications() {
    _notifications.clear();
    _notificationResponse = null;
    _errorMessage = null;
    _currentPage = 1;
    update();
  }
}