/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

GetPckageItemResponseModel getPckageItemResponseModelFromJson(String str) => GetPckageItemResponseModel.fromJson(json.decode(str));

String getPckageItemResponseModelToJson(GetPckageItemResponseModel data) => json.encode(data.toJson());

class GetPckageItemResponseModel {
    GetPckageItemResponseModel({
        required this.debugInfo,
        required this.data,
        required this.message,
    });

    DebugInfo debugInfo;
    List<Datum> data;
    String message;

    factory GetPckageItemResponseModel.fromJson(Map<dynamic, dynamic> json) => GetPckageItemResponseModel(
        debugInfo: DebugInfo.fromJson(json["debug_info"]),
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "debug_info": debugInfo.toJson(),
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
    };
}

class Datum {
    Datum({
        required this.updatedAt,
        required this.itemDetails,
        required this.itemType,
        required this.packageName,
        required this.createdAt,
        required this.id,
        required this.packageId,
        required this.createdById,
        required this.createdByName,
    });

    DateTime updatedAt;
    ItemDetails itemDetails;
    String itemType;
    String packageName;
    DateTime createdAt;
    int id;
    int packageId;
    int createdById;
    String createdByName;

    factory Datum.fromJson(Map<dynamic, dynamic> json) => Datum(
        updatedAt: DateTime.parse(json["updated_at"]),
        itemDetails: ItemDetails.fromJson(json["item_details"]),
        itemType: json["item_type"],
        packageName: json["package_name"],
        createdAt: DateTime.parse(json["created_at"]),
        id: json["id"],
        packageId: json["package_id"],
        createdById: json["created_by_id"],
        createdByName: json["created_by_name"],
    );

    Map<dynamic, dynamic> toJson() => {
        "updated_at": updatedAt.toIso8601String(),
        "item_details": itemDetails.toJson(),
        "item_type": itemType,
        "package_name": packageName,
        "created_at": createdAt.toIso8601String(),
        "id": id,
        "package_id": packageId,
        "created_by_id": createdById,
        "created_by_name": createdByName,
    };
}

class ItemDetails {
    ItemDetails({
        required this.id,
        required this.lengthSize,
        required this.title,
        required this.widthSize,
        required this.areaSqft,
    });

    int id;
    String lengthSize;
    String title;
    String widthSize;
    String areaSqft;

    factory ItemDetails.fromJson(Map<dynamic, dynamic> json) => ItemDetails(
        id: json["id"],
        lengthSize: json["length_size"],
        title: json["title"],
        widthSize: json["width_size"],
        areaSqft: json["area_sqft"],
    );

    Map<dynamic, dynamic> toJson() => {
        "id": id,
        "length_size": lengthSize,
        "title": title,
        "width_size": widthSize,
        "area_sqft": areaSqft,
    };
}

class DebugInfo {
    DebugInfo({
        required this.itemsCount,
        required this.userId,
        required this.packageId,
    });

    int itemsCount;
    int userId;
    String packageId;

    factory DebugInfo.fromJson(Map<dynamic, dynamic> json) => DebugInfo(
        itemsCount: json["items_count"],
        userId: json["user_id"],
        packageId: json["package_id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "items_count": itemsCount,
        "user_id": userId,
        "package_id": packageId,
    };
}
