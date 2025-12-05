import 'package:get/get.dart';
import '../config/environment.dart';
import 'logging_service.dart';

/// Generic pagination controller for list views
class PaginationController<T> extends GetxController {
  // Observable state
  final RxList<T> items = <T>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = true.obs;
  final RxString error = ''.obs;

  // Pagination state
  int currentPage = 1;
  final int pageSize;

  // Fetch function
  final Future<List<T>> Function(int page, int pageSize) fetchFunction;

  PaginationController({
    required this.fetchFunction,
    this.pageSize = Environment.defaultPageSize,
  });

  /// Load initial data
  Future<void> loadInitialData() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      error.value = '';
      currentPage = 1;

      LoggingService.debug('Loading initial data - Page: $currentPage');

      final newItems = await fetchFunction(currentPage, pageSize);

      items.value = newItems;
      hasMore.value = newItems.length >= pageSize;

      LoggingService.info('Loaded ${newItems.length} items');
    } catch (e, stackTrace) {
      error.value = e.toString();
      LoggingService.error('Failed to load initial data', e, stackTrace);
    } finally {
      isLoading.value = false;
    }
  }

  /// Load more data (pagination)
  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;

    try {
      isLoadingMore.value = true;
      error.value = '';
      currentPage++;

      LoggingService.debug('Loading more data - Page: $currentPage');

      final newItems = await fetchFunction(currentPage, pageSize);

      items.addAll(newItems);
      hasMore.value = newItems.length >= pageSize;

      LoggingService.info('Loaded ${newItems.length} more items');
    } catch (e, stackTrace) {
      error.value = e.toString();
      currentPage--; // Revert page increment on error
      LoggingService.error('Failed to load more data', e, stackTrace);
    } finally {
      isLoadingMore.value = false;
    }
  }

  /// Refresh data
  Future<void> refresh() async {
    LoggingService.debug('Refreshing data');
    await loadInitialData();
  }

  /// Clear all data
  void clear() {
    items.clear();
    currentPage = 1;
    hasMore.value = true;
    error.value = '';
  }
}

/// Pagination helper for building paginated lists
class PaginationHelper {
  /// Check if user has scrolled to bottom (for infinite scroll)
  static bool shouldLoadMore(
    double scrollPosition,
    double maxScrollExtent, {
    double threshold = 200,
  }) {
    return scrollPosition >= maxScrollExtent - threshold;
  }

  /// Calculate total pages
  static int calculateTotalPages(int totalItems, int pageSize) {
    return (totalItems / pageSize).ceil();
  }

  /// Get page range for pagination UI
  static List<int> getPageRange(
    int currentPage,
    int totalPages, {
    int maxVisible = 5,
  }) {
    if (totalPages <= maxVisible) {
      return List.generate(totalPages, (index) => index + 1);
    }

    final half = maxVisible ~/ 2;
    int start = currentPage - half;
    int end = currentPage + half;

    if (start < 1) {
      start = 1;
      end = maxVisible;
    }

    if (end > totalPages) {
      end = totalPages;
      start = totalPages - maxVisible + 1;
    }

    return List.generate(end - start + 1, (index) => start + index);
  }
}
