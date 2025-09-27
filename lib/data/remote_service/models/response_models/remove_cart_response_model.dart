/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

RemoveCartResponseModel removeCartResponseModelFromJson(String str) => RemoveCartResponseModel.fromJson(json.decode(str));

String removeCartResponseModelToJson(RemoveCartResponseModel data) => json.encode(data.toJson());

class RemoveCartResponseModel {
    RemoveCartResponseModel({
        required this.message,
    });

    String message;

    factory RemoveCartResponseModel.fromJson(Map<dynamic, dynamic> json) => RemoveCartResponseModel(
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "message": message,
    };
}
