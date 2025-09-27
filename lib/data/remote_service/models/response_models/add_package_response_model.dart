/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddPackageResponseModel addPackageResponseModelFromJson(String str) => AddPackageResponseModel.fromJson(json.decode(str));

String addPackageResponseModelToJson(AddPackageResponseModel data) => json.encode(data.toJson());

class AddPackageResponseModel {
    AddPackageResponseModel({
        required this.package,
        required this.message,
    });

    Package package;
    String message;

    factory AddPackageResponseModel.fromJson(Map<dynamic, dynamic> json) => AddPackageResponseModel(
        package: Package.fromJson(json["package"]),
        message: json["message"],
    );

    Map<dynamic, dynamic> toJson() => {
        "package": package.toJson(),
        "message": message,
    };
}

class Package {
    Package({
        required this.inactive,
        required this.keepPremium,
        required this.name,
        required this.id,
        required this.stateId,
        required this.districtId,
        required this.createdById,
        required this.cityId,
    });

    bool inactive;
    bool keepPremium;
    String name;
    int id;
    String stateId;
    String districtId;
    int createdById;
    String cityId;

    factory Package.fromJson(Map<dynamic, dynamic> json) => Package(
        inactive: json["inactive"],
        keepPremium: json["keep_premium"],
        name: json["name"],
        id: json["id"],
        stateId: json["state_id"],
        districtId: json["district_id"],
        createdById: json["created_by_id"],
        cityId: json["city_id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "inactive": inactive,
        "keep_premium": keepPremium,
        "name": name,
        "id": id,
        "state_id": stateId,
        "district_id": districtId,
        "created_by_id": createdById,
        "city_id": cityId,
    };
}
