import 'package:get/get.dart';
import '../models/order_model.dart';
import '../../../../services/api_service.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  final ApiService _apiService = Get.find<ApiService>();

  // Reactive variables
  var orders = <OrderModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedOrder = Rxn<OrderModel>();
  var currentPage = 1.obs;
  var totalPages = 1.obs;
  var hasNextPage = false.obs;
  var hasPrevPage = false.obs;

  // Filtered orders
  List<OrderModel> get shippedOrders =>
      orders.where((order) => order.isShipped).toList();

  List<OrderModel> get pendingOrders =>
      orders.where((order) => order.isPending).toList();

  List<OrderModel> get deliveredOrders =>
      orders.where((order) => order.isDelivered).toList();

  List<OrderModel> get cancelledOrders =>
      orders.where((order) => order.isCancelled).toList();

  // Fetch all orders with pagination
  Future<void> fetchOrders({int page = 1, int limit = 10}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final OrderResponse orderResponse = await _apiService.getOrders(page: page, limit: limit);

      if (page == 1) {
        orders.assignAll(orderResponse.orders);
      } else {
        orders.addAll(orderResponse.orders);
      }

      currentPage.value = orderResponse.page;
      totalPages.value = orderResponse.totalPages;
      hasNextPage.value = orderResponse.hasNextPage;
      hasPrevPage.value = orderResponse.hasPrevPage;

      print('✅ Loaded ${orders.length} orders (Page $page of $totalPages)');
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching orders: $e');

      // Clear orders on error
      if (page == 1) {
        orders.clear();
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch next page
  Future<void> fetchNextPage() async {
    if (hasNextPage.value && !isLoading.value) {
      await fetchOrders(page: currentPage.value + 1);
    }
  }

  // Fetch previous page
  Future<void> fetchPreviousPage() async {
    if (hasPrevPage.value && !isLoading.value) {
      await fetchOrders(page: currentPage.value - 1);
    }
  }

  // Fetch single order by ID
  Future<void> fetchOrderById(String orderId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final OrderModel order = await _apiService.getOrderById(orderId);
      selectedOrder.value = order;

      print('✅ Loaded order: ${order.id}');
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching order: $e');
      selectedOrder.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  // Fetch orders by status
  Future<void> fetchOrdersByStatus(String status) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final OrderResponse orderResponse = await _apiService.getOrdersByStatus(status);
      orders.assignAll(orderResponse.orders);

      print('✅ Loaded ${orders.length} $status orders');
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error fetching $status orders: $e');
      orders.clear();
    } finally {
      isLoading.value = false;
    }
  }

  // Create new order
  Future<bool> createNewOrder(Map<String, dynamic> orderData) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final OrderModel newOrder = await _apiService.createOrder(orderData);

      // Add new order to the beginning of the list
      orders.insert(0, newOrder);

      print('✅ Order created successfully: ${newOrder.id}');
      return true;
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception: ', '');
      print('❌ Error creating order: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Get order by index
  OrderModel getOrder(int index) {
    return orders[index];
  }

  // Get total orders count
  int get totalOrders => orders.length;

  // Get total amount of all orders
  double get totalAmount => orders.fold(0, (sum, order) => sum + order.totalAmount);

  // Refresh orders
  Future<void> refreshOrders() async {
    await fetchOrders(page: 1);
  }

  // Clear error
  void clearError() {
    errorMessage.value = '';
  }

  @override
  void onInit() {
    super.onInit();
    // Fetch orders when controller is initialized
    fetchOrders();
  }
}