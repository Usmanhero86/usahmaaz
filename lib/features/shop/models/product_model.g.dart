// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Brand _$BrandFromJson(Map<String, dynamic> json) =>
    Brand(id: json['_id'] as String, brandName: json['brandName'] as String);

Map<String, dynamic> _$BrandToJson(Brand instance) => <String, dynamic>{
  '_id': instance.id,
  'brandName': instance.brandName,
};

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: json['_id'] as String,
  productName: json['productName'] as String,
  ownerId: json['ownerId'] as String,
  cost: (json['cost'] as num).toDouble(),
  images: (json['productImages'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  description: json['description'] as String,
  stockStatus: json['stockStatus'] as String,
  brand: json['brand'] == null
      ? null
      : Brand.fromJson(json['brand'] as Map<String, dynamic>),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  version: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'productName': instance.productName,
      'ownerId': instance.ownerId,
      'cost': instance.cost,
      'productImages': instance.images,
      'description': instance.description,
      'stockStatus': instance.stockStatus,
      'brand': instance.brand,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.version,
    };
