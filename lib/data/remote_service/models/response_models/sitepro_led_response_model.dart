/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

SiteproLedResponseModel siteproLedResponseModelFromJson(String str) => SiteproLedResponseModel.fromJson(json.decode(str));

String siteproLedResponseModelToJson(SiteproLedResponseModel data) => json.encode(data.toJson());

class SiteproLedResponseModel {
    SiteproLedResponseModel({
        required this.serviceLocation,
        required this.itemId,
        required this.availableTo,
        required this.itemType,
        required this.latitude,
        required this.lengthSize,
        required this.title,
        required this.availableFrom,
        required this.step,
        required this.stateId,
        required this.districtId,
        required this.widthSize,
        required this.areaSqft,
        required this.longitude,
        required this.cityId,
    });

    String serviceLocation;
    int itemId;
    DateTime availableTo;
    String itemType;
    String latitude;
    String lengthSize;
    String title;
    DateTime availableFrom;
    int step;
    int stateId;
    int districtId;
    String widthSize;
    String areaSqft;
    String longitude;
    int cityId;

    factory SiteproLedResponseModel.fromJson(Map<dynamic, dynamic> json) => SiteproLedResponseModel(
        serviceLocation: json["service_location"],
        itemId: json["item_id"],
        availableTo: DateTime.parse(json["available_to"]),
        itemType: json["item_type"],
        latitude: json["latitude"],
        lengthSize: json["length_size"],
        title: json["title"],
        availableFrom: DateTime.parse(json["available_from"]),
        step: json["step"],
        stateId: json["state_id"],
        districtId: json["district_id"],
        widthSize: json["width_size"],
        areaSqft: json["area_sqft"],
        longitude: json["longitude"],
        cityId: json["city_id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "service_location": serviceLocation,
        "item_id": itemId,
        "available_to": "${availableTo.year.toString().padLeft(4, '0')}-${availableTo.month.toString().padLeft(2, '0')}-${availableTo.day.toString().padLeft(2, '0')}",
        "item_type": itemType,
        "latitude": latitude,
        "length_size": lengthSize,
        "title": title,
        "available_from": "${availableFrom.year.toString().padLeft(4, '0')}-${availableFrom.month.toString().padLeft(2, '0')}-${availableFrom.day.toString().padLeft(2, '0')}",
        "step": step,
        "state_id": stateId,
        "district_id": districtId,
        "width_size": widthSize,
        "area_sqft": areaSqft,
        "longitude": longitude,
        "city_id": cityId,
    };
}
