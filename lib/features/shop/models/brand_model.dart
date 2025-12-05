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

  // Add productsCount field
  @JsonKey(includeToJson: false, includeFromJson: false)
  final int? productsCount;

  BrandModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
    this.productsCount,
  });

  // CopyWith method for updating productsCount
  BrandModel copyWith({
    String? id,
    String? name,
    String? createdAt,
    String? updatedAt,
    int? version,
    int? productsCount,
  }) {
    return BrandModel(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      version: version ?? this.version,
      productsCount: productsCount ?? this.productsCount,
    );
  }

  // Since we're using actual product images from the API,
  // we don't need the image getter anymore for the promo slider
  // But we keep it for other parts of the app that might need it
  String get image {
    // Simple placeholder based on brand name
    final encodedName = Uri.encodeComponent(name);
    return 'https://via.placeholder.com/300x200/6F42C1/FFFFFF?text=$encodedName';
  }

  bool get isVerified => true;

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