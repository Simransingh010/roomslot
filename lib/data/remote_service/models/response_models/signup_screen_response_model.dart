/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

SignupScreenResponseModel signupScreenResponseModelFromJson(String str) => SignupScreenResponseModel.fromJson(json.decode(str));

String signupScreenResponseModelToJson(SignupScreenResponseModel data) => json.encode(data.toJson());

class SignupScreenResponseModel {
    SignupScreenResponseModel({
        required this.accessToken,
        required this.message,
        required this.user,
        required this.status,
    });

    String accessToken;
    String message;
    User user;
    String status;

    factory SignupScreenResponseModel.fromJson(Map<dynamic, dynamic> json) => SignupScreenResponseModel(
        accessToken: json["access_token"],
        message: json["message"],
        user: User.fromJson(json["user"]),
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "access_token": accessToken,
        "message": message,
        "user": user.toJson(),
        "status": status,
    };
}

class User {
    User({
        required this.updatedAt,
        required this.userId,
        required this.name,
        required this.createdAt,
        required this.phoneNumber,
        required this.id,
        required this.email,
    });

    DateTime updatedAt;
    int userId;
    String name;
    DateTime createdAt;
    String phoneNumber;
    int id;
    String email;

    factory User.fromJson(Map<dynamic, dynamic> json) => User(
        updatedAt: DateTime.parse(json["updated_at"]),
        userId: json["user_id"],
        name: json["name"],
        createdAt: DateTime.parse(json["created_at"]),
        phoneNumber: json["phone_number"],
        id: json["id"],
        email: json["email"],
    );

    Map<dynamic, dynamic> toJson() => {
        "updated_at": updatedAt.toIso8601String(),
        "user_id": userId,
        "name": name,
        "created_at": createdAt.toIso8601String(),
        "phone_number": phoneNumber,
        "id": id,
        "email": email,
    };
}
