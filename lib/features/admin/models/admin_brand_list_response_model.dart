import '../../shop/models/brand_model.dart';

class BrandListResponse {
  final bool success;
  final String message;
  final List<BrandModel> brands;
  final int? total;
  final int? page;
  final int? limit;
  final int? totalPages;

  BrandListResponse({
    required this.success,
    required this.message,
    required this.brands,
    this.total,
    this.page,
    this.limit,
    this.totalPages,
  });

  factory BrandListResponse.fromJson(Map<String, dynamic> json) {
    return BrandListResponse(
      success: json['success'] as bool? ?? true,
      message: json['message'] as String? ?? 'Brands fetched successfully',
      brands: (json['data'] as List<dynamic>? ?? json['brands'] as List<dynamic>? ?? [])
          .map((brandJson) => BrandModel.fromJson(brandJson as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': brands.map((brand) => brand.toJson()).toList(),
      'total': total,
      'page': page,
      'limit': limit,
      'totalPages': totalPages,
    };
  }
}