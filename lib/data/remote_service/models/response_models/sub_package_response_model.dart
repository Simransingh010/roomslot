/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

SubPackageResponseModel subPackageResponseModelFromJson(String str) => SubPackageResponseModel.fromJson(json.decode(str));

String subPackageResponseModelToJson(SubPackageResponseModel data) => json.encode(data.toJson());

class SubPackageResponseModel {
    SubPackageResponseModel({
        required this.subscriptionPackage,
        required this.message,
        required this.subscriptionApplied,
    });

    SubscriptionPackage subscriptionPackage;
    String message;
    SubscriptionApplied subscriptionApplied;

    factory SubPackageResponseModel.fromJson(Map<dynamic, dynamic> json) => SubPackageResponseModel(
        subscriptionPackage: SubscriptionPackage.fromJson(json["subscription_package"]),
        message: json["message"],
        subscriptionApplied: SubscriptionApplied.fromJson(json["subscription_applied"]),
    );

    Map<dynamic, dynamic> toJson() => {
        "subscription_package": subscriptionPackage.toJson(),
        "message": message,
        "subscription_applied": subscriptionApplied.toJson(),
    };
}

class SubscriptionApplied {
    SubscriptionApplied({
        required this.subscriptionPackageId,
        required this.updatedAt,
        required this.userId,
        required this.createdAt,
        required this.id,
    });

    int subscriptionPackageId;
    DateTime updatedAt;
    int userId;
    DateTime createdAt;
    int id;

    factory SubscriptionApplied.fromJson(Map<dynamic, dynamic> json) => SubscriptionApplied(
        subscriptionPackageId: json["subscription_package_id"],
        updatedAt: DateTime.parse(json["updated_at"]),
        userId: json["user_id"],
        createdAt: DateTime.parse(json["created_at"]),
        id: json["id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "subscription_package_id": subscriptionPackageId,
        "updated_at": updatedAt.toIso8601String(),
        "user_id": userId,
        "created_at": createdAt.toIso8601String(),
        "id": id,
    };
}

class SubscriptionPackage {
    SubscriptionPackage();

    factory SubscriptionPackage.fromJson(Map<dynamic, dynamic> json) => SubscriptionPackage(
    );

    Map<dynamic, dynamic> toJson() => {
    };
}
