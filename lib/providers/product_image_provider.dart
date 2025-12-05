import 'package:flutter/foundation.dart';

class ProductImageProvider extends ChangeNotifier {
  int _selectedProductImage = 0;

  int get selectedProductImage => _selectedProductImage;

  void updateSelectedImage(int index) {
    _selectedProductImage = index;
    notifyListeners();
  }

  void resetImageSelection() {
    _selectedProductImage = 0;
    notifyListeners();
  }
}
