import 'package:json_annotation/json_annotation.dart';
part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  @JsonKey(name: '_id')
  final String id;

  final String productName;
  final String ownerId;
  final double cost;

  @JsonKey(name: 'productImages')
  final List<String> images;

  final String description;
  final String stockStatus;
  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  ProductModel({
    required this.id,
    required this.productName,
    required this.ownerId,
    required this.cost,
    required this.images,
    required this.description,
    required this.stockStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  // Helper methods
  bool get isInStock => stockStatus == 'in-stock';
  bool get isOutOfStock => stockStatus == 'out-of-stock';

  // ENHANCED: Better Cloudinary URL handling
  String get firstImage {
    if (images.isEmpty) {
      print('⚠️ No images available for product: $productName');
      return 'assets/images/placeholder.jpg';
    }

    final String imageName = images.first;
    print('🖼️ Raw image from API: $imageName');

    // If it's already a full URL (Cloudinary), return as is
    if (imageName.startsWith('http://') || imageName.startsWith('https://')) {
      print('✅ Using full URL: $imageName');
      return imageName;
    }

    // If it's just a filename, construct Cloudinary URL
    // Adjust this based on your Cloudinary folder structure
    final String cloudinaryUrl = 'https://res.cloudinary.com/YOUR_CLOUD_NAME/image/upload/YOUR_FOLDER/$imageName';
    print('🔧 Constructed Cloudinary URL: $cloudinaryUrl');
    return cloudinaryUrl;
  }

  String get formattedPrice => cost.toStringAsFixed(2);
}