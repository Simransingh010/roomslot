/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

SalientFeatureResponseModel salientFeatureResponseModelFromJson(String str) => SalientFeatureResponseModel.fromJson(json.decode(str));

String salientFeatureResponseModelToJson(SalientFeatureResponseModel data) => json.encode(data.toJson());

class SalientFeatureResponseModel {
    SalientFeatureResponseModel({
        required this.stage,
        required this.data,
        required this.message,
    });

    String stage;
    Data data;
    String message;

    factory SalientFeatureResponseModel.fromJson(Map<dynamic, dynamic> json) => SalientFeatureResponseModel(
        stage: json["stage"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "stage": stage,
        "data": data.toJson(),
        "message": message,
    };
}

class Data {
    Data({
        required this.featureText,
        required this.itemId,
        required this.itemType,
    });

    String featureText;
    String itemId;
    String itemType;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        featureText: json["feature_text"],
        itemId: json["item_id"],
        itemType: json["item_type"],
    );

    Map<dynamic, dynamic> toJson() => {
        "feature_text": featureText,
        "item_id": itemId,
        "item_type": itemType,
    };
}
