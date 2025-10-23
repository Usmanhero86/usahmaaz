import '../../shop/models/brand_model.dart';

class CreateBrandResponse {
  final bool success;
  final String message;
  final BrandModel brand;

  CreateBrandResponse({
    required this.success,
    required this.message,
    required this.brand,
  });

  factory CreateBrandResponse.fromJson(Map<String, dynamic> json) {
    return CreateBrandResponse(
      success: json['success'] as bool? ?? true,
      message: json['message'] as String? ?? 'Brand created successfully',
      brand: BrandModel.fromJson(json['data'] ?? json), // Handle both wrapped and direct response
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': brand.toJson(),
    };
  }
}