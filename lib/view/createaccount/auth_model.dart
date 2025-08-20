

import 'package:meta/meta.dart';
import 'dart:convert';

class AuthSignUpModel {
    final String username;
    final String email;
    final String password;

    AuthSignUpModel({
        required this.username,
        required this.email,
        required this.password,
    });

    factory AuthSignUpModel.fromRawJson(String str) => AuthSignUpModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AuthSignUpModel.fromJson(Map<String, dynamic> json) => AuthSignUpModel(
        username: json["username"],
        email: json["email"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "username": username,
        "email": email,
        "password": password,
    };
}

