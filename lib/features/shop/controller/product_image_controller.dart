import 'package:get/get.dart';

class ProductImageController extends GetxController {
  var selectedProductImage = 0.obs;

  void updateSelectedImage(int index) {
    selectedProductImage.value = index;
  }

  void resetImageSelection() {
    selectedProductImage.value = 0;
  }
}