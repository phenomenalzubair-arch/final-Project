// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

LoginResponse loginResponseFromJson(String str) =>
    LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
  final String token;
  final String tokenType;
  final int expiresInSeconds;
  final String refreshToken;
  final int refreshExpiresInSeconds;

  LoginResponse({
    required this.token,
    required this.tokenType,
    required this.expiresInSeconds,
    required this.refreshToken,
    required this.refreshExpiresInSeconds,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    token: json["token"],
    tokenType: json["tokenType"],
    expiresInSeconds: json["expiresInSeconds"],
    refreshToken: json["refreshToken"],
    refreshExpiresInSeconds: json["refreshExpiresInSeconds"],
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "tokenType": tokenType,
    "expiresInSeconds": expiresInSeconds,
    "refreshToken": refreshToken,
    "refreshExpiresInSeconds": refreshExpiresInSeconds,
  };
}


