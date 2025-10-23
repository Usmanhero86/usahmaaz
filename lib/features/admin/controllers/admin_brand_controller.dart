import 'package:get/get.dart';
import '../../shop/models/brand_model.dart';
import '../models/create_brand_response_model.dart';

class AdminBrandController extends GetxController {
  static AdminBrandController get instance => Get.find();

  final RxList<BrandModel> _brands = <BrandModel>[].obs;
  final RxBool _isLoading = false.obs;

  List<BrandModel> get brands => _brands;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    fetchBrands();
    super.onInit();
  }

  Future<void> fetchBrands() async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 2));

      // Mock data
      _brands.assignAll([
        BrandModel(
          id: "68f26b3ccabbb2fce9ac717a",
          name: "Nikes",
          createdAt: "2025-10-17T16:13:48.943Z",
          updatedAt: "2025-10-17T16:14:21.947Z",
          version: 0,
        ),
        BrandModel(
          id: "68a9c48c55731d41a0f2fd24",
          name: "hpp",
          createdAt: "2025-08-23T13:39:24.453Z",
          updatedAt: "2025-08-23T13:41:14.950Z",
          version: 0,
        ),
      ]);

      _isLoading.value = false;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to fetch brands: $e');
    }
  }

  // Create new brand
  Future<bool> createBrand(String brandName) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      // final response = await yourApiService.createBrand({'brandName': brandName});
      // final createResponse = CreateBrandResponse.fromJson(response);

      // Mock API response based on your JSON
      await Future.delayed(Duration(seconds: 2));

      final mockResponse = CreateBrandResponse(
        success: true,
        message: 'Brand created successfully',
        brand: BrandModel(
          id: "68f8ed885a906f0e50473c8e", // Mock ID
          name: brandName,
          createdAt: DateTime.now().toIso8601String(),
          updatedAt: DateTime.now().toIso8601String(),
          version: 0,
        ),
      );

      if (mockResponse.success) {
        _brands.insert(0, mockResponse.brand);
        _isLoading.value = false;
        Get.snackbar('Success', mockResponse.message);
        return true;
      } else {
        _isLoading.value = false;
        Get.snackbar('Error', 'Failed to create brand');
        return false;
      }
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to create brand: $e');
      return false;
    }
  }

  // Alternative create method that handles direct API response
  Future<bool> createBrandFromResponse(Map<String, dynamic> response) async {
    try {
      _isLoading.value = true;

      // Handle different response structures
      BrandModel newBrand;

      if (response.containsKey('data')) {
        // Wrapped response: {success: true, message: "...", data: {...}}
        final createResponse = CreateBrandResponse.fromJson(response);
        newBrand = createResponse.brand;
      } else {
        // Direct response: {brandName: "...", _id: "...", ...}
        newBrand = BrandModel.fromJson(response);
      }

      _brands.insert(0, newBrand);
      _isLoading.value = false;

      Get.snackbar('Success', 'Brand created successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to create brand: $e');
      return false;
    }
  }

  Future<bool> updateBrand(String brandId, String newBrandName) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 1));

      final index = _brands.indexWhere((b) => b.id == brandId);
      if (index != -1) {
        final updatedBrand = BrandModel(
          id: _brands[index].id,
          name: newBrandName,
          createdAt: _brands[index].createdAt,
          updatedAt: DateTime.now().toIso8601String(),
          version: _brands[index].version,
        );
        _brands[index] = updatedBrand;
      }

      _isLoading.value = false;
      Get.snackbar('Success', 'Brand updated successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to update brand: $e');
      return false;
    }
  }

  Future<bool> deleteBrand(String brandId) async {
    try {
      _isLoading.value = true;

      // Replace with your actual API call
      await Future.delayed(Duration(seconds: 1));

      _brands.removeWhere((b) => b.id == brandId);
      _isLoading.value = false;

      Get.snackbar('Success', 'Brand deleted successfully');
      return true;
    } catch (e) {
      _isLoading.value = false;
      Get.snackbar('Error', 'Failed to delete brand: $e');
      return false;
    }
  }
}