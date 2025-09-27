/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

UploadMediaResponseModel uploadMediaResponseModelFromJson(String str) => UploadMediaResponseModel.fromJson(json.decode(str));

String uploadMediaResponseModelToJson(UploadMediaResponseModel data) => json.encode(data.toJson());

class UploadMediaResponseModel {
    UploadMediaResponseModel({
        required this.data,
        required this.message,
    });

    Data data;
    String message;

    factory UploadMediaResponseModel.fromJson(Map<dynamic, dynamic> json) => UploadMediaResponseModel(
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
        required this.relatedimages,
        required this.itemId,
        required this.itemType,
    });

    List<Relatedimage> relatedimages;
    String itemId;
    String itemType;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        relatedimages: List<Relatedimage>.from(json["relatedimages"].map((x) => Relatedimage.fromJson(x))),
        itemId: json["item_id"],
        itemType: json["item_type"],
    );

    Map<dynamic, dynamic> toJson() => {
        "relatedimages": List<dynamic>.from(relatedimages.map((x) => x.toJson())),
        "item_id": itemId,
        "item_type": itemType,
    };
}

class Relatedimage {
    Relatedimage({
        required this.name,
        required this.id,
        required this.type,
        required this.url,
    });

    String name;
    int id;
    String type;
    String url;

    factory Relatedimage.fromJson(Map<dynamic, dynamic> json) => Relatedimage(
        name: json["name"],
        id: json["id"],
        type: json["type"],
        url: json["url"],
    );

    Map<dynamic, dynamic> toJson() => {
        "name": name,
        "id": id,
        "type": type,
        "url": url,
    };
}
