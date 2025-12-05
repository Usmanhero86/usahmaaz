import 'package:flutter/foundation.dart';
import '../features/shop/models/brand_model.dart';
import '../features/admin/models/create_brand_response_model.dart';

class AdminBrandProvider extends ChangeNotifier {
  List<BrandModel> _brands = [];
  bool _isLoading = false;

  List<BrandModel> get brands => List.unmodifiable(_brands);
  bool get isLoading => _isLoading;

  Future<void> fetchBrands() async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 2));

      _brands = [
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
      ];

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createBrand(String brandName) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 2));

      final mockResponse = CreateBrandResponse(
        success: true,
        message: 'Brand created successfully',
        brand: BrandModel(
          id: "68f8ed885a906f0e50473c8e",
          name: brandName,
          createdAt: DateTime.now().toIso8601String(),
          updatedAt: DateTime.now().toIso8601String(),
          version: 0,
        ),
      );

      if (mockResponse.success) {
        _brands.insert(0, mockResponse.brand);
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateBrand(String brandId, String newBrandName) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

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

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteBrand(String brandId) async {
    try {
      _isLoading = true;
      notifyListeners();

      await Future.delayed(const Duration(seconds: 1));

      _brands.removeWhere((b) => b.id == brandId);
      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
