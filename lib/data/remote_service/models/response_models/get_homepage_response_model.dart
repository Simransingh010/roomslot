/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

GetHomepageResponseModel getHomepageResponseModelFromJson(String str) =>
    GetHomepageResponseModel.fromJson(json.decode(str));

String getHomepageResponseModelToJson(GetHomepageResponseModel data) =>
    json.encode(data.toJson());

class GetHomepageResponseModel {
  GetHomepageResponseModel({
    required this.allData,
    required this.message,
    required this.homeScreenItem,
    required this.status,
  });

  final AllData allData;
  final String message;
  final List<HomeScreenItem> homeScreenItem;
  final String status;

  factory GetHomepageResponseModel.fromJson(Map<String, dynamic> json) =>
      GetHomepageResponseModel(
        allData: AllData.fromJson(json["all_data"] ?? {}),
        message: json["message"] ?? "",
        homeScreenItem: List<HomeScreenItem>.from(
            (json["home_screen_item"] ?? [])
                .map((x) => HomeScreenItem.fromJson(x))),
        status: json["status"] ?? "",
      );

  Map<dynamic, dynamic> toJson() => {
        "all_data": allData.toJson(),
        "message": message,
        "home_screen_item":
            List<dynamic>.from(homeScreenItem.map((x) => x.toJson())),
        "status": status,
      };
}

class AllData {
  AllData({
    required this.explorePackage,
    required this.exploreHoarding,
    required this.exploreLedScreen,
  });

  List<Explore> explorePackage;
  List<Explore> exploreHoarding;
  List<Explore> exploreLedScreen;

  factory AllData.fromJson(Map<String, dynamic> json) => AllData(
        explorePackage: json["explore_package"] != null
            ? List<Explore>.from(
                json["explore_package"].map((x) => Explore.fromJson(x)))
            : [],
        exploreHoarding: json["explore_hoarding"] != null
            ? List<Explore>.from(
                json["explore_hoarding"].map((x) => Explore.fromJson(x)))
            : [],
        exploreLedScreen: json["explore_led_screen"] != null
            ? List<Explore>.from(
                json["explore_led_screen"].map((x) => Explore.fromJson(x)))
            : [],
      );

  Map<dynamic, dynamic> toJson() => {
        "explore_package":
            List<dynamic>.from(explorePackage.map((x) => x.toJson())),
        "explore_hoarding":
            List<dynamic>.from(exploreHoarding.map((x) => x.toJson())),
        "explore_led_screen":
            List<dynamic>.from(exploreLedScreen.map((x) => x.toJson())),
      };
}

class Explore {
  Explore({
    this.image,
    this.serviceLocation,
    required this.price,
    this.itemType,
    required this.id,
    this.title,
    required this.availabilityStatus,
  });

  final String? image;
  final String? serviceLocation;
  final int price;
  final String? itemType;
  final int id;
  final String? title;
  final AvailabilityStatus availabilityStatus;

  factory Explore.fromJson(Map<String, dynamic> json) => Explore(
        image: json["image"],
        serviceLocation: json["service_location"],
        price: json["price"] ?? 0,
        itemType: json["item_type"],
        id: json["id"] ?? 0,
        title: json["title"],
        availabilityStatus:
            AvailabilityStatus.fromJson(json["availability_status"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "image": image,
        "service_location": serviceLocation,
        "price": price,
        "item_type": itemType,
        "id": id,
        "title": title,
        "availability_status": availabilityStatus.toJson(),
      };
}

class AvailabilityStatus {
  AvailabilityStatus({
    required this.isCurrentlyAvailable,
    required this.nextAvailableDate,
    required this.bookingRange,
    this.daysAvailable,
    this.isBookable,
  });

  final bool isCurrentlyAvailable;
  final String nextAvailableDate;
  final BookingRange bookingRange;
  final double? daysAvailable;
  final bool? isBookable;

  factory AvailabilityStatus.fromJson(Map<String, dynamic> json) =>
      AvailabilityStatus(
        isCurrentlyAvailable: json["is_currently_available"] ?? false,
        nextAvailableDate: json["next_available_date"] ?? "",
        bookingRange: BookingRange.fromJson(json["booking_range"] ?? {}),
        daysAvailable: json["days_available"]?.toDouble(),
        isBookable: json["is_bookable"],
      );

  Map<String, dynamic> toJson() => {
        "is_currently_available": isCurrentlyAvailable,
        "next_available_date": nextAvailableDate,
        "booking_range": bookingRange.toJson(),
        "days_available": daysAvailable,
        "is_bookable": isBookable,
      };
}

class BookingRange {
  BookingRange({
    required this.from,
    required this.to,
  });

  final String from;
  final String to;

  factory BookingRange.fromJson(Map<String, dynamic> json) => BookingRange(
        from: json["from"] ?? "",
        to: json["to"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}

class ExplorePackage {
  ExplorePackage({
    required this.image,
    required this.itemType,
    required this.name,
    required this.id,
    required this.itemsCount,
  });

  String? image;
  String itemType;
  String name;
  int id;
  ItemsCount itemsCount;

  factory ExplorePackage.fromJson(Map<String, dynamic> json) => ExplorePackage(
        image: json["image"],
        itemType: json["item_type"],
        name: json["name"],
        id: json["id"],
        itemsCount: ItemsCount.fromJson(json["items_count"]),
      );

  Map<String, dynamic> toJson() => {
        "image": image,
        "item_type": itemType,
        "name": name,
        "id": id,
        "items_count": itemsCount.toJson(),
      };
}

class ItemsCount {
  ItemsCount({
    required this.ledScreens,
    required this.hoardings,
  });

  int ledScreens;
  int hoardings;

  factory ItemsCount.fromJson(Map<String, dynamic> json) => ItemsCount(
        ledScreens: json["led_screens"],
        hoardings: json["hoardings"],
      );

  Map<String, dynamic> toJson() => {
        "led_screens": ledScreens,
        "hoardings": hoardings,
      };
}

class HomeScreenItem {
  HomeScreenItem({
    required this.heading,
    required this.dataType,
    required this.id,
    required this.elementItems,
  });

  final String heading;
  final String dataType;
  final int id;
  final List<ElementItem> elementItems;

  factory HomeScreenItem.fromJson(Map<dynamic, dynamic> json) => HomeScreenItem(
        heading: json["heading"] ?? "",
        dataType: json["data_type"] ?? "",
        id: json["id"] ?? 0,
        elementItems: List<ElementItem>.from(
            (json["element_items"] ?? []).map((x) => ElementItem.fromJson(x))),
      );

  Map<dynamic, dynamic> toJson() => {
        "heading": heading,
        "data_type": dataType,
        "id": id,
        "element_items":
            List<dynamic>.from(elementItems.map((x) => x.toJson())),
      };
}

class ElementItem {
  ElementItem({
    required this.id,
    this.imageLink,
    required this.action,
    required this.data,
    required this.caption,
  });

  final int id;
  final String? imageLink;
  final String action;
  final String data;
  final String caption;

  factory ElementItem.fromJson(Map<String, dynamic> json) => ElementItem(
        id: json["id"] ?? 0,
        imageLink: json["image_link"],
        action: json["action"] ?? "",
        data: json["data"] ?? "",
        caption: json["caption"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "image_link": imageLink,
        "action": action,
        "data": data,
        "caption": caption,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
