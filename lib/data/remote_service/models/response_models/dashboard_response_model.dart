/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

DashboardResponseModel dashboardResponseModelFromJson(String str) => DashboardResponseModel.fromJson(json.decode(str));

String dashboardResponseModelToJson(DashboardResponseModel data) => json.encode(data.toJson());

class DashboardResponseModel {
    final Data data;
    final String status;

    DashboardResponseModel({
        required this.data,
        required this.status,
    });

    factory DashboardResponseModel.fromJson(Map<String, dynamic> json) => DashboardResponseModel(
        data: Data.fromJson(json["data"]),
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "data": data.toJson(),
        "status": status,
    };
}

class Data {
    final Subscription subscription;
    final Earnings earnings;
    final Inventory inventory;
    final Bookings bookings;
    final PremiumStatus premiumStatus;
    final List<TopLocation> topLocations;

    Data({
        required this.subscription,
        required this.earnings,
        required this.inventory,
        required this.bookings,
        required this.premiumStatus,
        required this.topLocations,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        subscription: Subscription.fromJson(json["subscription"]),
        earnings: Earnings.fromJson(json["earnings"]),
        inventory: Inventory.fromJson(json["inventory"]),
        bookings: Bookings.fromJson(json["bookings"]),
        premiumStatus: PremiumStatus.fromJson(json["premium_status"]),
        topLocations: List<TopLocation>.from(
            json["top_locations"].map((x) => TopLocation.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "subscription": subscription.toJson(),
        "earnings": earnings.toJson(),
        "inventory": inventory.toJson(),
        "bookings": bookings.toJson(),
        "premium_status": premiumStatus.toJson(),
        "top_locations": List<dynamic>.from(topLocations.map((x) => x.toJson())),
    };
}

class Subscription {
    final String validTill;
    final String packageName;
    final bool isActive;

    Subscription({
        required this.validTill,
        required this.packageName,
        required this.isActive,
    });

    factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
        validTill: json["valid_till"],
        packageName: json["package_name"],
        isActive: json["is_active"],
    );

    Map<String, dynamic> toJson() => {
        "valid_till": validTill,
        "package_name": packageName,
        "is_active": isActive,
    };
}

class Earnings {
    final List<int> monthlyData;
    final int total;
    final List<String> labels;

    Earnings({
        required this.monthlyData,
        required this.total,
        required this.labels,
    });

    factory Earnings.fromJson(Map<String, dynamic> json) => Earnings(
        monthlyData: List<int>.from(json["monthly_data"].map((x) => x)),
        total: json["total"],
        labels: List<String>.from(json["labels"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "monthly_data": List<dynamic>.from(monthlyData.map((x) => x)),
        "total": total,
        "labels": List<dynamic>.from(labels.map((x) => x)),
    };
}

class Inventory {
    final int total;
    final InventoryItem ledScreens;
    final InventoryItem hoardings;

    Inventory({
        required this.total,
        required this.ledScreens,
        required this.hoardings,
    });

    factory Inventory.fromJson(Map<String, dynamic> json) => Inventory(
        total: json["total"],
        ledScreens: InventoryItem.fromJson(json["led_screens"]),
        hoardings: InventoryItem.fromJson(json["hoardings"]),
    );

    Map<String, dynamic> toJson() => {
        "total": total,
        "led_screens": ledScreens.toJson(),
        "hoardings": hoardings.toJson(),
    };
}

class InventoryItem {
    final int total;
    final int available;
    final int booked;
    final int inProgress;

    InventoryItem({
        required this.total,
        required this.available,
        required this.booked,
        required this.inProgress,
    });

    factory InventoryItem.fromJson(Map<String, dynamic> json) => InventoryItem(
        total: json["total"],
        available: json["available"],
        booked: json["booked"],
        inProgress: json["in_progress"],
    );

    Map<String, dynamic> toJson() => {
        "total": total,
        "available": available,
        "booked": booked,
        "in_progress": inProgress,
    };
}

class Bookings {
    final int active;
    final int ledScreens;
    final int hoardings;
    final int packages;

    Bookings({
        required this.active,
        required this.ledScreens,
        required this.hoardings,
        required this.packages,
    });

    factory Bookings.fromJson(Map<String, dynamic> json) => Bookings(
        active: json["active"],
        ledScreens: json["led_screens"],
        hoardings: json["hoardings"],
        packages: json["packages"],
    );

    Map<String, dynamic> toJson() => {
        "active": active,
        "led_screens": ledScreens,
        "hoardings": hoardings,
        "packages": packages,
    };
}

class PremiumStatus {
    final int ledScreens;
    final int hoardings;
    final int packages;

    PremiumStatus({
        required this.ledScreens,
        required this.hoardings,
        required this.packages,
    });

    factory PremiumStatus.fromJson(Map<String, dynamic> json) => PremiumStatus(
        ledScreens: json["led_screens"],
        hoardings: json["hoardings"],
        packages: json["packages"],
    );

    Map<String, dynamic> toJson() => {
        "led_screens": ledScreens,
        "hoardings": hoardings,
        "packages": packages,
    };
}

class TopLocation {
    final String city;
    final String state;
    final int totalItems;
    final int activeBookings;
    final int totalBookings;
    final int revenue;
    final int occupancyRate;
    final double avgRevenuePerItem;
    final double performanceScore;
    final double performancePercentage;

    TopLocation({
        required this.city,
        required this.state,
        required this.totalItems,
        required this.activeBookings,
        required this.totalBookings,
        required this.revenue,
        required this.occupancyRate,
        required this.avgRevenuePerItem,
        required this.performanceScore,
        required this.performancePercentage,
    });

    factory TopLocation.fromJson(Map<String, dynamic> json) => TopLocation(
        city: json["city"],
        state: json["state"],
        totalItems: json["total_items"],
        activeBookings: json["active_bookings"],
        totalBookings: json["total_bookings"],
        revenue: json["revenue"],
        occupancyRate: json["occupancy_rate"],
        avgRevenuePerItem: json["avg_revenue_per_item"]?.toDouble() ?? 0.0,
        performanceScore: json["performance_score"]?.toDouble() ?? 0.0,
        performancePercentage: json["performance_percentage"]?.toDouble() ?? 0.0,
    );

    Map<String, dynamic> toJson() => {
        "city": city,
        "state": state,
        "total_items": totalItems,
        "active_bookings": activeBookings,
        "total_bookings": totalBookings,
        "revenue": revenue,
        "occupancy_rate": occupancyRate,
        "avg_revenue_per_item": avgRevenuePerItem,
        "performance_score": performanceScore,
        "performance_percentage": performancePercentage,
    };
}
