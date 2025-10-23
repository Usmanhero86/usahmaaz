// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminLoginResponse _$AdminLoginResponseFromJson(Map<String, dynamic> json) =>
    AdminLoginResponse(
      token: json['token'] as String,
      user: AdminUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AdminLoginResponseToJson(AdminLoginResponse instance) =>
    <String, dynamic>{'token': instance.token, 'user': instance.user};
