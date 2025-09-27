/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

UpdateUserProfileResponseModel updateUserProfileResponseMFromJson(String str) =>
    UpdateUserProfileResponseModel.fromJson(json.decode(str));

String updateUserProfileResponseModelToJson(
        UpdateUserProfileResponseModel data) =>
    json.encode(data.toJson());

class UpdateUserProfileResponseModel {
  UpdateUserProfileResponseModel({
    required this.message,
    required this.user,
    required this.status,
  });

  String message;
  User user;
  String status;

  factory UpdateUserProfileResponseModel.fromJson(Map<dynamic, dynamic> json) =>
      UpdateUserProfileResponseModel(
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
    required this.address,
    required this.role,
    required this.gender,
    required this.city,
    required this.dateOfBirth,
    required this.photo,
    required this.userId,
    required this.district,
    required this.name,
    required this.phoneNumber,
    required this.id,
    required this.state,
    required this.email,
  });

  String address;
  String role;
  String gender;
  String city;
  DateTime dateOfBirth;
  String photo;
  int userId;
  String district;
  String name;
  String phoneNumber;
  int id;
  String state;
  String email;

  factory User.fromJson(Map<dynamic, dynamic> json) => User(
        address: json["address"],
        role: json["role"],
        gender: json["gender"],
        city: json["city"],
        dateOfBirth: DateTime.parse(json["date_of_birth"]),
        photo: json["photo"],
        userId: json["user_id"],
        district: json["district"],
        name: json["name"],
        phoneNumber: json["phone_number"],
        id: json["id"],
        state: json["state"],
        email: json["email"],
      );

  Map<dynamic, dynamic> toJson() => {
        "address": address,
        "role": role,
        "gender": gender,
        "city": city,
        "date_of_birth":
            "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
        "photo": photo,
        "user_id": userId,
        "district": district,
        "name": name,
        "phone_number": phoneNumber,
        "id": id,
        "state": state,
        "email": email,
      };
}
