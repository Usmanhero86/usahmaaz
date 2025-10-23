import 'package:json_annotation/json_annotation.dart';
part 'admin_auth_response_model.g.dart';

@JsonSerializable()
class AdminRegisterRequest {
  final String fullName;
  final String email;
  final String password;
  final String role;

  AdminRegisterRequest({
    required this.fullName,
    required this.email,
    required this.password,
    required this.role,
  });

  factory AdminRegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$AdminRegisterRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRegisterRequestToJson(this);
}

// Response Model
@JsonSerializable()
class AdminAuthResponse {
  final bool success;
  final String message;
  final AdminUser? user;
  final String? token;

  AdminAuthResponse({
    required this.success,
    required this.message,
    this.user,
    this.token,
  });

  factory AdminAuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AdminAuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AdminAuthResponseToJson(this);
}

@JsonSerializable()
class AdminUser {
  @JsonKey(name: '_id')
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String createdAt;
  final String updatedAt;
  @JsonKey(name: '__v')
  final int version;

  AdminUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory AdminUser.fromJson(Map<String, dynamic> json) =>
      _$AdminUserFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserToJson(this);

  static AdminUser empty() => AdminUser(
    id: '',
    fullName: '',
    email: '',
    role: '',
    createdAt: '',
    updatedAt: '',
    version: 0,
  );
}