# Migration Guide - Code Improvements

This guide helps you migrate from the old code structure to the new improved architecture.

## Overview of Changes

### 1. ✅ Fixed Deprecated APIs
- **CloudinaryContext** → **CloudinaryObject**
- **withOpacity()** → **withValues(alpha: value)**

### 2. 🔧 New Services Added

#### LoggingService
Replaces all `print()` statements with proper logging.

**Before:**
```dart
print('🔄 Fetching products...');
print('❌ Error: $e');
```

**After:**
```dart
LoggingService.info('Fetching products');
LoggingService.error('Failed to fetch products', e);
```

#### AuthService
Manages authentication tokens and headers.

**Before:**
```dart
final storage = GetStorage();
final token = storage.read('token');
```

**After:**
```dart
final token = AuthService.getToken();
final headers = AuthService.getAuthHeaders();
```

#### CacheService
Handles data caching with expiration.

**Before:**
```dart
// No caching
final products = await apiService.getProducts();
```

**After:**
```dart
// Check cache first
final cached = CacheService.getCachedProducts();
if (cached != null) return cached;

// Fetch and cache
final products = await apiService.getProducts();
await CacheService.cacheProducts(products);
```

#### ErrorHandlerService
Centralized error handling with user-friendly messages.

**Before:**
```dart
try {
  await operation();
} catch (e) {
  Get.snackbar('Error', e.toString());
}
```

**After:**
```dart
ErrorHandlerService.handleAsync(
  () => operation(),
  context: 'Operation name',
  successMessage: 'Operation completed',
  showLoading: true,
);
```

### 3. 🌍 Environment Configuration

**Before:**
```dart
static const String baseUrl = 'https://task5-node.onrender.com';
```

**After:**
```dart
import '../config/environment.dart';

final url = Environment.apiUrl;
final cloudName = Environment.cloudinaryName;
```

### 4. 🔄 API Service Improvements

#### Using the New API Service

**Before:**
```dart
final response = await http.get(Uri.parse('$baseUrl/products'));
if (response.statusCode == 200) {
  // Handle response
}
```

**After:**
```dart
// Automatic retry, error handling, and caching
final products = await ApiServiceImproved.getProducts(useCache: true);
```

### 5. 📄 Pagination Support

**New Feature:**
```dart
// Create pagination controller
final paginationController = PaginationController<ProductModel>(
  fetchFunction: (page, pageSize) async {
    return await ApiServiceImproved.getProducts();
  },
);

// Load initial data
await paginationController.loadInitialData();

// Load more (infinite scroll)
await paginationController.loadMore();

// Refresh
await paginationController.refresh();
```

### 6. 🔍 Search Functionality

**New Feature:**
```dart
// Create search controller
final searchController = SearchController<ProductModel>(
  localSearchFunction: (product, query) {
    return product.productName.toLowerCase().contains(query.toLowerCase());
  },
);

// Set items
searchController.setItems(products);

// Search
await searchController.search('query');

// Clear search
searchController.clearSearch();
```

### 7. 🖼️ Image Caching

**New Feature:**
```dart
// Use cached network image widget
CachedNetworkImageWidget(
  imageUrl: product.firstImage,
  width: 100,
  height: 100,
  fit: BoxFit.cover,
  placeholder: CircularProgressIndicator(),
  errorWidget: Icon(Icons.error),
)

// Or manually cache images
final cachedImage = await ImageCacheService.getImage(imageUrl);
```

## Step-by-Step Migration

### Step 1: Update Dependencies
```bash
flutter pub get
```

### Step 2: Update main.dart
Already updated with:
- CloudinaryObject instead of CloudinaryContext
- Environment configuration
- LoggingService initialization

### Step 3: Update API Calls

Find all instances of `ApiService` and consider migrating to `ApiServiceImproved`:

```dart
// Old
final products = await Get.find<ApiService>().getProducts();

// New (with error handling)
final products = await ErrorHandlerService.handleAsync(
  () => ApiServiceImproved.getProducts(useCache: true),
  context: 'Fetching products',
  showLoading: true,
);
```

### Step 4: Replace print() Statements

Use Find & Replace in your IDE:
- Find: `print\('(.+?)'\);`
- Replace with appropriate LoggingService method

### Step 5: Update Controllers

Add error handling to your controllers:

```dart
class ProductController extends GetxController {
  Future<void> fetchProducts() async {
    await ErrorHandlerService.handleAsync(
      () async {
        final products = await ApiServiceImproved.getProducts();
        // Update state
      },
      context: 'Fetching products',
      showLoading: true,
    );
  }
}
```

### Step 6: Add Pagination to Lists

For product lists, order lists, etc.:

```dart
class ProductListScreen extends StatelessWidget {
  final controller = Get.put(PaginationController<ProductModel>(
    fetchFunction: (page, pageSize) => ApiServiceImproved.getProducts(),
  ));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return CircularProgressIndicator();
        }
        
        return ListView.builder(
          itemCount: controller.items.length,
          itemBuilder: (context, index) {
            // Check if near bottom
            if (index == controller.items.length - 1) {
              controller.loadMore();
            }
            return ProductCard(product: controller.items[index]);
          },
        );
      }),
    );
  }
}
```

### Step 7: Add Search Functionality

Add search to your screens:

```dart
class ProductSearchScreen extends StatelessWidget {
  final searchController = Get.put(SearchController<ProductModel>(
    localSearchFunction: (product, query) {
      return product.productName.toLowerCase().contains(query.toLowerCase());
    },
  ));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: (query) => searchController.search(query),
          decoration: InputDecoration(hintText: 'Search products...'),
        ),
      ),
      body: Obx(() => ListView.builder(
        itemCount: searchController.searchResults.length,
        itemBuilder: (context, index) {
          return ProductCard(product: searchController.searchResults[index]);
        },
      )),
    );
  }
}
```

## Configuration

### Environment Variables

1. Copy `.env.example` to `.env`
2. Fill in your actual values
3. Update `lib/config/environment.dart` if needed

### Running with Different Environments

```bash
# Development (default)
flutter run

# Staging
flutter run --dart-define=ENV=staging

# Production
flutter run --dart-define=ENV=production
```

## Testing the Changes

1. **Test API calls**: Verify all API endpoints work with new service
2. **Test error handling**: Disconnect network and verify error messages
3. **Test caching**: Check that data loads from cache when available
4. **Test pagination**: Scroll to bottom and verify more items load
5. **Test search**: Verify search returns correct results

## Rollback Plan

If you need to rollback:
1. The old `ApiService` is still available
2. Old code will continue to work alongside new code
3. Migrate gradually, one feature at a time

## Benefits of Migration

✅ Better error handling with user-friendly messages  
✅ Automatic retry logic for failed requests  
✅ Data caching for improved performance  
✅ Proper logging for debugging  
✅ Environment-based configuration  
✅ Pagination support for large lists  
✅ Search functionality  
✅ Image caching  
✅ Type-safe error handling  
✅ Cleaner, more maintainable code  

## Need Help?

If you encounter issues during migration:
1. Check the logs using LoggingService
2. Verify environment configuration
3. Test API endpoints individually
4. Review error messages in ErrorHandlerService

## Next Steps

After migration:
1. Add unit tests for new services
2. Implement remaining features (search, filters)
3. Add analytics tracking
4. Optimize performance
5. Add more comprehensive error handling
