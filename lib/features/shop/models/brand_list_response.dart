import 'package:json_annotation/json_annotation.dart';
import 'brand_model.dart';
part 'brand_list_response.g.dart';

@JsonSerializable()
class BrandListResponse {
  final List<BrandModel> brands;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  BrandListResponse({
    required this.brands,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory BrandListResponse.fromJson(Map<String, dynamic> json) {
    return BrandListResponse(
      brands: (json['brands'] as List<dynamic>)
          .map((e) => BrandModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'brands': brands.map((brand) => brand.toJson()).toList(),
      'total': total,
      'page': page,
      'limit': limit,
      'totalPages': totalPages,
    };
  }
}