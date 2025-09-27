/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddLedResponseModel addLedResponseModelFromJson(String str) =>
    AddLedResponseModel.fromJson(json.decode(str));

String addLedResponseModelToJson(AddLedResponseModel data) =>
    json.encode(data.toJson());

class AddLedResponseModel {
  AddLedResponseModel({
    this.data,
    this.stage,
    this.message,
  });

  Data? data;
  String? stage;
  String? message;

  factory AddLedResponseModel.fromJson(Map<dynamic, dynamic> json) =>
      AddLedResponseModel(
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
        stage: json["stage"],
        message: json["message"],
      );

  Map<dynamic, dynamic> toJson() => {
        "data": data?.toJson(),
        "stage": stage,
        "message": message,
      };
}

class Data {
  Data({
    this.serviceLocation,
    this.availableTo,
    this.itemType,
    this.latitude,
    this.available,
    this.lengthSize,
    this.title,
    this.availableFrom,
    this.stateId,
    this.districtId,
    this.createdById,
    this.id,
    this.widthSize,
    this.areaSqft,
    this.longitude,
    this.cityId,
    this.status,
  });

  String? serviceLocation;
  DateTime? availableTo;
  String? itemType;
  String? latitude;
  int? available;
  String? lengthSize;
  String? title;
  DateTime? availableFrom;
  String? stateId;
  String? districtId;
  int? createdById;
  int? id;
  String? widthSize;
  String? areaSqft;
  String? longitude;
  String? cityId;
  int? status;

  factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        serviceLocation: json["service_location"],
        availableTo: json["available_to"] != null
            ? DateTime.parse(json["available_to"])
            : null,
        itemType: json["item_type"],
        latitude: json["latitude"],
        available: json["available"],
        lengthSize: json["length_size"],
        title: json["title"],
        availableFrom: json["available_from"] != null
            ? DateTime.parse(json["available_from"])
            : null,
        stateId: json["state_id"],
        districtId: json["district_id"],
        createdById: json["created_by_id"],
        id: json["id"],
        widthSize: json["width_size"],
        areaSqft: json["area_sqft"],
        longitude: json["longitude"],
        cityId: json["city_id"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "service_location": serviceLocation,
        "available_to": availableTo?.toIso8601String(),
        "item_type": itemType,
        "latitude": latitude,
        "available": available,
        "length_size": lengthSize,
        "title": title,
        "available_from": availableFrom?.toIso8601String(),
        "state_id": stateId,
        "district_id": districtId,
        "created_by_id": createdById,
        "id": id,
        "width_size": widthSize,
        "area_sqft": areaSqft,
        "longitude": longitude,
        "city_id": cityId,
        "status": status,
      };
}
