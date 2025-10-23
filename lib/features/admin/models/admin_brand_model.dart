class BrandModel {
  final String id;
  final String name;
  final String createdAt;
  final String updatedAt;
  final int version;

  BrandModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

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

  static BrandModel empty() => BrandModel(
    id: '',
    name: '',
    createdAt: '',
    updatedAt: '',
    version: 0,
  );
}