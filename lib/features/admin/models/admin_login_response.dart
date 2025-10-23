import 'package:json_annotation/json_annotation.dart';
import 'admin_user_model.dart';
part 'admin_login_response.g.dart';

@JsonSerializable()
class AdminLoginResponse {
  final String token;
  final AdminUser user;

  AdminLoginResponse({
    required this.token,
    required this.user,
  });

  factory AdminLoginResponse.fromJson(Map<String, dynamic> json) =>
      _$AdminLoginResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AdminLoginResponseToJson(this);
}