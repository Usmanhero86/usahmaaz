import 'package:get/get.dart';

class ProductAttributeController extends GetxController {
  // Selected attributes
  final selectedColorIndex = 0.obs;
  final selectedSizeIndex = 0.obs;
  final quantity = 1.obs;

  // Available options (you can make these dynamic based on product data)
  final List<String> availableColors = ['Green', 'Blue', 'Red', 'Black', 'White'];
  final List<String> availableSizes = ['SE 34', 'EU 21', 'AU 15', 'US 10', 'UK 9'];

  // Check if product is on sale
  bool get isOnSale => selectedColorIndex.value == 1 || selectedSizeIndex.value == 2;

  // Calculate current price based on selections
  double getCurrentPrice(double basePrice) {
    double price = basePrice;

    // Apply discounts based on selections
    if (selectedColorIndex.value == 1) {
      price *= 0.9; // 10% discount for blue color
    }
    if (selectedSizeIndex.value == 2) {
      price *= 0.95; // 5% discount for AU 15 size
    }

    return price;
  }

  // Get variation description based on selections
  String getSelectedVariationDescription() {
    final color = availableColors[selectedColorIndex.value];
    final size = availableSizes[selectedSizeIndex.value];
    final price = getCurrentPrice(100); // You can pass actual base price

    return 'Selected: $color, $size. This premium product offers excellent quality and comfort. '
        'Perfect for everyday use with durable materials and stylish design.';
  }

  // Increase quantity
  void increaseQuantity() {
    quantity.value++;
  }

  // Decrease quantity
  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  // Reset attributes for new product
  void resetAttributes() {
    selectedColorIndex.value = 0;
    selectedSizeIndex.value = 0;
    quantity.value = 1;
  }
}