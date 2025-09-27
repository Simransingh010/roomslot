/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

GetStateResponseModel getStateResponseModelFromJson(String str) => GetStateResponseModel.fromJson(json.decode(str));

String getStateResponseModelToJson(GetStateResponseModel data) => json.encode(data.toJson());

class GetStateResponseModel {
    GetStateResponseModel({
        required this.name,
        required this.id,
    });

    String name;
    int id;

    factory GetStateResponseModel.fromJson(Map<dynamic, dynamic> json) => GetStateResponseModel(
        name: json["name"],
        id: json["id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "name": name,
        "id": id,
    };
}
