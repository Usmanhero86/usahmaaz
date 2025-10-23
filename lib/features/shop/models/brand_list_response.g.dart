// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandListResponse _$BrandListResponseFromJson(Map<String, dynamic> json) =>
    BrandListResponse(
      brands: (json['brands'] as List<dynamic>)
          .map((e) => BrandModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
    );

Map<String, dynamic> _$BrandListResponseToJson(BrandListResponse instance) =>
    <String, dynamic>{
      'brands': instance.brands,
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
    };
