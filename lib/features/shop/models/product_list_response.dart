import 'package:json_annotation/json_annotation.dart';
import 'product_model.dart';
part 'product_list_response.g.dart';

@JsonSerializable()
class ProductListResponse {
  final List<ProductModel> products;
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  ProductListResponse({
    required this.products,
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory ProductListResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProductListResponseToJson(this);
}