import 'package:json_annotation/json_annotation.dart';
part 'brand_model.g.dart';

@JsonSerializable()
class BrandModel {
  @JsonKey(name: '_id')
  final String id;

  @JsonKey(name: 'brandName')
  final String name;

  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  BrandModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  String get image {
    final brandImages = {
      'Nikes': 'assets/images/brands/nike.png',
      'ADDIDAS': 'assets/images/brands/adidas.png',
      'hpp': 'assets/images/brands/hp.png',
      'dell': 'assets/images/brands/dell.png',
    };
    return brandImages[name] ?? 'assets/images/brands/default.png';
  }

  int get productsCount {
    final productCounts = {
      'Nikes': 27,
      'ADDIDAS': 18,
      'hpp': 15,
      'dell': 22,
    };
    return productCounts[name] ?? 10;
  }

  bool get isVerified => true;

  // Use code generation instead of manual implementation
  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json['_id'] as String? ?? '',
      name: json['brandName'] as String? ?? '',
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
      version: (json['__v'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'brandName': name,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': version,
    };
  }
}