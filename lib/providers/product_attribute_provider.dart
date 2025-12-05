import 'package:flutter/foundation.dart';

class ProductAttributeProvider extends ChangeNotifier {
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 0;
  int _quantity = 1;

  int get selectedColorIndex => _selectedColorIndex;
  int get selectedSizeIndex => _selectedSizeIndex;
  int get quantity => _quantity;

  final List<String> availableColors = [
    'Green',
    'Blue',
    'Red',
    'Black',
    'White',
  ];
  final List<String> availableSizes = [
    'SE 34',
    'EU 21',
    'AU 15',
    'US 10',
    'UK 9',
  ];

  bool get isOnSale => _selectedColorIndex == 1 || _selectedSizeIndex == 2;

  void setColorIndex(int index) {
    _selectedColorIndex = index;
    notifyListeners();
  }

  void setSizeIndex(int index) {
    _selectedSizeIndex = index;
    notifyListeners();
  }

  double getCurrentPrice(double basePrice) {
    double price = basePrice;
    if (_selectedColorIndex == 1) price *= 0.9;
    if (_selectedSizeIndex == 2) price *= 0.95;
    return price;
  }

  String getSelectedVariationDescription() {
    final color = availableColors[_selectedColorIndex];
    final size = availableSizes[_selectedSizeIndex];
    return 'Selected: $color, $size. This premium product offers excellent quality and comfort. '
        'Perfect for everyday use with durable materials and stylish design.';
  }

  void increaseQuantity() {
    _quantity++;
    notifyListeners();
  }

  void decreaseQuantity() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }

  void resetQuantity() {
    _quantity = 1;
    notifyListeners();
  }

  void resetAttributes() {
    _selectedColorIndex = 0;
    _selectedSizeIndex = 0;
    _quantity = 1;
    notifyListeners();
  }
}
