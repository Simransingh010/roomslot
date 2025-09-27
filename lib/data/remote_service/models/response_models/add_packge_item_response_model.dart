/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddPackgeItemResponseModel addPackgeItemResponseModelFromJson(String str) => AddPackgeItemResponseModel.fromJson(json.decode(str));

String addPackgeItemResponseModelToJson(AddPackgeItemResponseModel data) => json.encode(data.toJson());

class AddPackgeItemResponseModel {
    AddPackgeItemResponseModel({
        required this.data,
        required this.enteredData,
        required this.message,
    });

    Data data;
    Data enteredData;
    String message;

    factory AddPackgeItemResponseModel.fromJson(Map<dynamic, dynamic> json) => AddPackgeItemResponseModel(
        data: Data.fromJson(json["data"]),
        enteredData: Data.fromJson(json["entered_data"]),
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "entered_data": enteredData.toJson(),
        "message": message,
    };
}

class Data {
    Data({
        required this.itemId,
        required this.itemType,
        required this.packageId,
        this.createdBy,
    });

    String itemId;
    String itemType;
    String packageId;
    int? createdBy;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        itemId: json["item_id"],
        itemType: json["item_type"],
        packageId: json["package_id"],
        createdBy: json["created_by"],
    );

    Map<dynamic, dynamic> toJson() => {
        "item_id": itemId,
        "item_type": itemType,
        "package_id": packageId,
        "created_by": createdBy,
    };
}
