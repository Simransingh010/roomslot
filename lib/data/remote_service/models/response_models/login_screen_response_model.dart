/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

LoginScreenResponseModel loginScreenResponseModelFromJson(String str) => LoginScreenResponseModel.fromJson(json.decode(str));

String loginScreenResponseModelToJson(LoginScreenResponseModel data) => json.encode(data.toJson());

class LoginScreenResponseModel {
    LoginScreenResponseModel({
        required this.accessToken,
        required this.userRole,
        required this.userEmail,
        required this.userPhoneNumber,
        required this.userName,
        required this.message,
        required this.tokenType,
        required this.status,
    });

    String accessToken;
    String userRole;
    String userEmail;
    String userPhoneNumber;
    String userName;
    String message;
    String tokenType;
    String status;

    factory LoginScreenResponseModel.fromJson(Map<dynamic, dynamic> json) => LoginScreenResponseModel(
        accessToken: json["access_token"],
        userRole: json["user_role"],
        userEmail: json["user_email"],
        userPhoneNumber: json["user_phone_number"],
        userName: json["user_name"],
        message: json["message"],
        tokenType: json["token_type"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "access_token": accessToken,
        "user_role": userRole,
        "user_email": userEmail,
        "user_phone_number": userPhoneNumber,
        "user_name": userName,
        "message": message,
        "token_type": tokenType,
        "status": status,
    };
}
