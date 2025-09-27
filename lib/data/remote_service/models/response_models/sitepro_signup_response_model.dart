/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

SiteproSignupResponseModel siteproSignupResponseModelFromJson(String str) =>
    SiteproSignupResponseModel.fromJson(json.decode(str));

String siteproSignupResponseModelToJson(SiteproSignupResponseModel data) =>
    json.encode(data.toJson());

class SiteproSignupResponseModel {
  SiteproSignupResponseModel({
    required this.message,
    required this.user,
    required this.status,
  });

  String message;
  User user;
  String status;

  factory SiteproSignupResponseModel.fromJson(Map<dynamic, dynamic> json) =>
      SiteproSignupResponseModel(
        message: json["message"],
        user: User.fromJson(json["user"]),
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "user": user.toJson(),
        "status": status,
      };
}

class User {
  User({
    required this.userEmail,
    required this.role,
    required this.gender,
    required this.dateOfBirth,
    required this.userId,
    required this.name,
    required this.phoneNumber,
    required this.id,
    required this.email,
  });

  String userEmail;
  String role;
  String gender;
  DateTime dateOfBirth;
  int userId;
  String name;
  String phoneNumber;
  int id;
  String email;

  factory User.fromJson(Map<dynamic, dynamic> json) => User(
        userEmail: json["user_email"],
        role: json["role"],
        gender: json["gender"],
        dateOfBirth: DateTime.parse(json["date_of_birth"]),
        userId: json["user_id"],
        name: json["name"],
        phoneNumber: json["phone_number"],
        id: json["id"],
        email: json["email"],
      );

  Map<dynamic, dynamic> toJson() => {
        "user_email": userEmail,
        "role": role,
        "gender": gender,
        "date_of_birth":
            "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
        "user_id": userId,
        "name": name,
        "phone_number": phoneNumber,
        "id": id,
        "email": email,
      };
}
