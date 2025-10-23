// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRegisterRequest _$AdminRegisterRequestFromJson(
  Map<String, dynamic> json,
) => AdminRegisterRequest(
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  password: json['password'] as String,
  role: json['role'] as String,
);

Map<String, dynamic> _$AdminRegisterRequestToJson(
  AdminRegisterRequest instance,
) => <String, dynamic>{
  'fullName': instance.fullName,
  'email': instance.email,
  'password': instance.password,
  'role': instance.role,
};

AdminAuthResponse _$AdminAuthResponseFromJson(Map<String, dynamic> json) =>
    AdminAuthResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      user: json['user'] == null
          ? null
          : AdminUser.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String?,
    );

Map<String, dynamic> _$AdminAuthResponseToJson(AdminAuthResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'user': instance.user,
      'token': instance.token,
    };

AdminUser _$AdminUserFromJson(Map<String, dynamic> json) => AdminUser(
  id: json['_id'] as String,
  fullName: json['fullName'] as String,
  email: json['email'] as String,
  role: json['role'] as String,
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
  version: (json['__v'] as num).toInt(),
);

Map<String, dynamic> _$AdminUserToJson(AdminUser instance) => <String, dynamic>{
  '_id': instance.id,
  'fullName': instance.fullName,
  'email': instance.email,
  'role': instance.role,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  '__v': instance.version,
};
