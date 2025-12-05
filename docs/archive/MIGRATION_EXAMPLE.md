# GetX to Provider Migration - Practical Example

## Example: CartController → CartProvider

This example shows exactly how to migrate the CartController from GetX to Provider.

---

## BEFORE: GetX Implementation

### 1. Controller (lib/features/shop/controller/cart_controller.dart)

```dart
import 'package:get/get.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  // Reactive cart items list
  var cartItems = <CartItem>[].obs;

  // Computed properties
  int get totalItems => cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalCartValue => cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  double get orderTotal => subtotal + shippingFee + taxFee;

  // Add item to cart
  void addToCart({
    required ProductModel product,
    required String selectedColor,
    required String selectedSize,
    required int quantity,
    required double unitPrice,
  }) {
    final existingItemIndex = cartItems.indexWhere((item) =>
        item.product.id == product.id &&
        item.selectedColor == selectedColor &&
        item.selectedSize == selectedSize);

    if (existingItemIndex != -1) {
      cartItems[existingItemIndex].quantity += quantity;
    } else {
      final newItem = CartItem(
        product: product,
        selectedColor: selectedColor,
        selectedSize: selectedSize,
        quantity: quantity,
        unitPrice: unitPrice,
      );
      cartItems.add(newItem);
    }
    cartItems.refresh(); // Force UI update
  }

  void removeFromCart(int index) {
    if (index >= 0 && index < cartItems.length) {
      cartItems.removeAt(index);
      cartItems.refresh();
    }
  }

  void clearCart() {
    cartItems.clear();
    cartItems.refresh();
  }
}
```

### 2. Dependency Injection (lib/bindings/general_bindings.dart)

```dart
class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartController());
  }
}
```

### 3. UI Usage (lib/common/widget/product_cart/cart_menu_icon.dart)

```dart
class CartMenuIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    
    return Obx(() => Stack(
      children: [
        IconButton(
          onPressed: () => Get.to(() => CartScreen()),
          icon: Icon(Iconsax.shopping_bag),
        ),
        if (cartController.totalItems > 0)
          Positioned(
            right: 0,
            child: Container(
              child: Text('${cartController.totalItems}'),
            ),
          ),
      ],
    ));
  }
}
```

---

## AFTER: Provider Implementation

### 1. Provider (lib/providers/cart_provider.dart)

```dart
import 'package:flutter/foundation.dart';
import '../features/shop/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  // Private cart items list
  List<CartItem> _cartItems = [];

  // Getters
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  
  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalCartValue => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);
  
  double get subtotal => totalCartValue;
  
  double get taxFee => subtotal * 0.01;
  
  double get shippingFee => subtotal * 0.02;
  
  double get orderTotal => subtotal + shippingFee + taxFee;

  // Add item to cart
  void addToCart({
    required ProductModel product,
    required String selectedColor,
    required String selectedSize,
    required int quantity,
    required double unitPrice,
  }) {
    final existingItemIndex = _cartItems.indexWhere((item) =>
        item.product.id == product.id &&
        item.selectedColor == selectedColor &&
        item.selectedSize == selectedSize);

    if (existingItemIndex != -1) {
      _cartItems[existingItemIndex].quantity += quantity;
      print('🛒 Updated quantity for ${product.productName}');
    } else {
      final newItem = CartItem(
        product: product,
        selectedColor: selectedColor,
        selectedSize: selectedSize,
        quantity: quantity,
        unitPrice: unitPrice,
      );
      _cartItems.add(newItem);
      print('🛒 Added ${product.productName} to cart');
    }
    
    notifyListeners(); // Notify UI to rebuild
    print('🛒 Cart updated. Total items: $totalItems');
  }

  // Remove item from cart
  void removeFromCart(int index) {
    if (index >= 0 && index < _cartItems.length) {
      final removedItem = _cartItems[index];
      _cartItems.removeAt(index);
      notifyListeners();
      print('🛒 Removed ${removedItem.product.productName} from cart');
    }
  }

  // Update item quantity
  void updateQuantity(int index, int newQuantity) {
    if (index >= 0 && index < _cartItems.length && newQuantity > 0) {
      _cartItems[index].quantity = newQuantity;
      notifyListeners();
      print('🛒 Updated quantity. Total items: $totalItems');
    }
  }

  // Clear entire cart
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
    print('🛒 Cart cleared');
  }

  // Get item count for a specific product
  int getProductCount(String productId) {
    return _cartItems
        .where((item) => item.product.id == productId)
        .fold(0, (sum, item) => sum + item.quantity);
  }

  // Check if product is in cart
  bool isProductInCart(String productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }
}
```

### 2. Dependency Injection (lib/main.dart)

```dart
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Core services
        Provider(create: (_) => NetworkManager()),
        Provider(create: (_) => ApiService()),
        
        // State providers
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        // ... add all other providers
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: UAppTheme.lightTheme,
        darkTheme: UAppTheme.darkTheme,
        home: const AppStartupScreen(),
      ),
    );
  }
}
```

### 3. UI Usage - Option A: Consumer (lib/common/widget/product_cart/cart_menu_icon.dart)

```dart
class CartMenuIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        return Stack(
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartScreen()),
                );
              },
              icon: Icon(Iconsax.shopping_bag),
            ),
            if (cartProvider.totalItems > 0)
              Positioned(
                right: 0,
                child: Container(
                  child: Text('${cartProvider.totalItems}'),
                ),
              ),
          ],
        );
      },
    );
  }
}
```

### 3. UI Usage - Option B: Selector (More Optimized)

```dart
class CartMenuIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CartScreen()),
            );
          },
          icon: Icon(Iconsax.shopping_bag),
        ),
        Selector<CartProvider, int>(
          selector: (context, cart) => cart.totalItems,
          builder: (context, totalItems, child) {
            if (totalItems == 0) return SizedBox.shrink();
            return Positioned(
              right: 0,
              child: Container(
                child: Text('$totalItems'),
              ),
            );
          },
        ),
      ],
    );
  }
}
```

### 4. Accessing Provider in Methods (without context)

```dart
// In a widget with context
class ProductDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              // Read provider without listening to changes
              final cartProvider = context.read<CartProvider>();
              cartProvider.addToCart(
                product: product,
                selectedColor: selectedColor,
                selectedSize: selectedSize,
                quantity: 1,
                unitPrice: product.cost,
              );
              
              // Show snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Added to cart')),
              );
            },
            child: Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}
```

---

## Key Differences Summary

| Aspect | GetX | Provider |
|--------|------|----------|
| **Controller/Provider** | `GetxController` | `ChangeNotifier` |
| **Reactive Variables** | `.obs` | Regular variables + `notifyListeners()` |
| **UI Updates** | `Obx(() => ...)` | `Consumer<T>()` or `Selector<T, R>()` |
| **Dependency Injection** | `Get.put()`, `Get.lazyPut()` | `MultiProvider` in widget tree |
| **Access Provider** | `Get.find<T>()` | `context.read<T>()` or `Provider.of<T>()` |
| **Watch Changes** | Automatic with `.obs` | `context.watch<T>()` or `Consumer<T>` |
| **Navigation** | `Get.to()`, `Get.back()` | `Navigator.push()`, `Navigator.pop()` |
| **Context Required** | ❌ No | ✅ Yes (for most operations) |

---

## Migration Steps for Each Controller

1. Create new file in `lib/providers/` folder
2. Change `extends GetxController` to `extends ChangeNotifier`
3. Remove `.obs` from all variables
4. Add `notifyListeners()` after state changes
5. Replace `Get.find()` with `context.read()` or `Provider.of()`
6. Update all UI widgets using `Consumer` or `Selector`
7. Test thoroughly
8. Remove old controller file

---

## Testing the Migration

```dart
// Before (GetX)
test('should add item to cart', () {
  final controller = CartController();
  controller.addToCart(/* params */);
  expect(controller.totalItems, 1);
});

// After (Provider)
test('should add item to cart', () {
  final provider = CartProvider();
  provider.addToCart(/* params */);
  expect(provider.totalItems, 1);
});
```

Provider is actually easier to test since it doesn't require GetX initialization!
