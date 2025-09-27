/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddHoardingResponseModel addHoardingResponseModelFromJson(String str) => AddHoardingResponseModel.fromJson(json.decode(str));

String addHoardingResponseModelToJson(AddHoardingResponseModel data) => json.encode(data.toJson());

class AddHoardingResponseModel {
    AddHoardingResponseModel({
        required this.stage,
        required this.data,
        required this.message,
    });

    String stage;
    Data data;
    String message;

    factory AddHoardingResponseModel.fromJson(Map<dynamic, dynamic> json) => AddHoardingResponseModel(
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
        required this.serviceLocation,
        required this.itemType,
        required this.latitude,
        required this.available,
        required this.lengthSize,
        required this.title,
        required this.type,
        required this.stateId,
        required this.districtId,
        required this.createdById,
        required this.id,
        required this.widthSize,
        required this.areaSqft,
        required this.longitude,
        required this.cityId,
        required this.status,
    });

    String serviceLocation;
    String itemType;
    String latitude;
    int available;
    String lengthSize;
    String title;
    String type;
    String stateId;
    String districtId;
    int createdById;
    int id;
    String widthSize;
    String areaSqft;
    String longitude;
    String cityId;
    int status;

    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        serviceLocation: json["service_location"],
        itemType: json["item_type"],
        latitude: json["latitude"],
        available: json["available"],
        lengthSize: json["length_size"],
        title: json["title"],
        type: json["type"],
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
        "item_type": itemType,
        "latitude": latitude,
        "available": available,
        "length_size": lengthSize,
        "title": title,
        "type": type,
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
