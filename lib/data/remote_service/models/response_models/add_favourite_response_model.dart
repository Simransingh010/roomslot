/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddFavouriteResponseModel addFavouriteResponseModelFromJson(String str) => AddFavouriteResponseModel.fromJson(json.decode(str));

String addFavouriteResponseModelToJson(AddFavouriteResponseModel data) => json.encode(data.toJson());

class AddFavouriteResponseModel {
    AddFavouriteResponseModel({
        required this.data,
        required this.message,
    });

    Data data;
    String message;

    factory AddFavouriteResponseModel.fromJson(Map<dynamic, dynamic> json) => AddFavouriteResponseModel(
        data: Data.fromJson(json["data"]),
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "message": message,
    };
}

class Data {
    Data({
        required this.ledScreenId,
        required this.updatedAt,
        required this.userId,
        required this.itemType,
        required this.createdAt,
        required this.id,
    });

    String ledScreenId;
    DateTime updatedAt;
    int userId;
    String itemType;
    DateTime createdAt;
    int id;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        ledScreenId: json["led_screen_id"],
        updatedAt: DateTime.parse(json["updated_at"]),
        userId: json["user_id"],
        itemType: json["item_type"],
        createdAt: DateTime.parse(json["created_at"]),
        id: json["id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "led_screen_id": ledScreenId,
        "updated_at": updatedAt.toIso8601String(),
        "user_id": userId,
        "item_type": itemType,
        "created_at": createdAt.toIso8601String(),
        "id": id,
    };
}
