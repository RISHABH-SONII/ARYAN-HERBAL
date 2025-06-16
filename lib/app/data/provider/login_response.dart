import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  bool? status;
  String? message;
  LoginResponseData? data;
  String? role;

  LoginResponse({this.status, this.message, this.data, this.role});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}

@JsonSerializable()
class LoginResponseData {
  @JsonKey(name: 'user_id')
  String? userId;
  String? image;
  String? username;
  String? email;
  String? token;
  @JsonKey(name: 'expires_at')
  String? expiresAt;

  LoginResponseData({this.userId, this.image, this.username, this.email, this.token, this.expiresAt});

  factory LoginResponseData.fromJson(Map<String, dynamic> json) => _$LoginResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseDataToJson(this);
}
