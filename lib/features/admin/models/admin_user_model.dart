import 'package:json_annotation/json_annotation.dart';
part 'admin_user_model.g.dart';

@JsonSerializable()
class AdminUser {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String email;
  final String role;
  final String createdAt;
  final String updatedAt;

  AdminUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AdminUser.fromJson(Map<String, dynamic> json) =>
      _$AdminUserFromJson(json);
  Map<String, dynamic> toJson() => _$AdminUserToJson(this);

  static AdminUser empty() => AdminUser(
    id: '',
    name: '',
    email: '',
    role: '',
    createdAt: '',
    updatedAt: '',
  );
}