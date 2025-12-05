import 'package:flutter/foundation.dart';
import '../features/shop/models/order_model.dart';
import '../services/api_service.dart';
import '../services/logging_service.dart';

class OrderProvider extends ChangeNotifier {
  final ApiService _apiService;

  OrderProvider(this._apiService);

  List<OrderModel> _orders = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<OrderModel> get orders => List.unmodifiable(_orders);
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  List<OrderModel> getOrdersByStatus(String status) {
    return _orders
        .where(
          (order) => order.shippingStatus.toLowerCase() == status.toLowerCase(),
        )
        .toList();
  }

  List<OrderModel> get pendingOrders => getOrdersByStatus('pending');
  List<OrderModel> get shippedOrders => getOrdersByStatus('shipped');
  List<OrderModel> get deliveredOrders => getOrdersByStatus('delivered');

  Future<void> fetchOrders() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      LoggingService.info('🔄 Fetching orders from API...');

      final response = await _apiService.getOrders();

      LoggingService.info(
        '✅ Orders fetched successfully: ${response.docs.length} orders',
      );

      _orders = response.docs;

      for (final order in _orders) {
        LoggingService.info('📦 Order: ${order.orderNumber}');
        LoggingService.info('   - Status: ${order.shippingStatus}');
        LoggingService.info('   - Total: \$${order.totalAmount}');
        LoggingService.info('   - Items: ${order.items.length}');
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      LoggingService.error('❌ Error fetching orders: $e');
      _orders = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshOrders() async {
    await fetchOrders();
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
