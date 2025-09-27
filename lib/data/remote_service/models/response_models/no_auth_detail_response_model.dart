/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

NoAuthDetailResponseModel noAuthDetailResponseModelFromJson(String str) =>
    NoAuthDetailResponseModel.fromJson(json.decode(str));

String noAuthDetailResponseModelToJson(NoAuthDetailResponseModel data) =>
    json.encode(data.toJson());

class NoAuthDetailResponseModel {
  NoAuthDetailResponseModel({
    required this.data,
    required this.status,
  });

  Data data;
  String status;

  factory NoAuthDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      NoAuthDetailResponseModel(
        data: Data.fromJson(json["data"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
        "status": status,
      };
}

class Data {
  Data({
    required this.id,
    required this.title,
    required this.description,
    required this.serviceLocation,
    required this.dimensions,
    required this.price,
    required this.priceSettings,
    required this.images,
    required this.location,
    required this.salientFeatures,
    required this.availability,
    required this.isInCart,
    required this.isInFavorites,
    required this.itemType,
  });

  int id;
  String title;
  String? description;
  String serviceLocation;
  Dimensions dimensions;
  int price;
  PriceSettings priceSettings;
  List<ImageData> images;
  Location location;
  List<SalientFeature> salientFeatures;
  Availability availability;
  bool isInCart;
  bool isInFavorites;
  String itemType;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        serviceLocation: json["service_location"],
        dimensions: Dimensions.fromJson(json["dimensions"]),
        price: json["price"],
        priceSettings: PriceSettings.fromJson(json["price_settings"]),
        images: List<ImageData>.from(
            json["images"].map((x) => ImageData.fromJson(x))),
        location: Location.fromJson(json["location"]),
        salientFeatures: List<SalientFeature>.from(
            json["salient_features"].map((x) => SalientFeature.fromJson(x))),
        availability: Availability.fromJson(json["availability"]),
        isInCart: json["is_in_cart"],
        isInFavorites: json["is_in_favorites"],
        itemType: json["item_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "service_location": serviceLocation,
        "dimensions": dimensions.toJson(),
        "price": price,
        "price_settings": priceSettings.toJson(),
        "images": List<dynamic>.from(images.map((x) => x.toJson())),
        "location": location.toJson(),
        "salient_features":
            List<dynamic>.from(salientFeatures.map((x) => x.toJson())),
        "availability": availability.toJson(),
        "is_in_cart": isInCart,
        "is_in_favorites": isInFavorites,
        "item_type": itemType,
      };
}

class Dimensions {
  Dimensions({
    required this.width,
    required this.length,
    required this.areaSqft,
  });

  String width;
  String length;
  String areaSqft;

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
        width: json["width"],
        length: json["length"],
        areaSqft: json["area_sqft"],
      );

  Map<String, dynamic> toJson() => {
        "width": width,
        "length": length,
        "area_sqft": areaSqft,
      };
}

class PriceSettings {
  PriceSettings({
    required this.id,
    required this.noMonth,
    required this.price,
  });

  int id;
  int noMonth;
  int price;

  factory PriceSettings.fromJson(Map<String, dynamic> json) => PriceSettings(
        id: json["id"],
        noMonth: json["no_month"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "no_month": noMonth,
        "price": price,
      };
}

class ImageData {
  ImageData({
    required this.id,
    required this.name,
    required this.url,
  });

  int id;
  String name;
  String url;

  factory ImageData.fromJson(Map<String, dynamic> json) => ImageData(
        id: json["id"],
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "url": url,
      };
}

class Location {
  Location({
    required this.state,
    required this.district,
    required this.city,
    required this.latitude,
    required this.longitude,
  });

  String state;
  String district;
  String city;
  String latitude;
  String longitude;

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        state: json["state"],
        district: json["district"],
        city: json["city"],
        latitude: json["latitude"],
        longitude: json["longitude"],
      );

  Map<String, dynamic> toJson() => {
        "state": state,
        "district": district,
        "city": city,
        "latitude": latitude,
        "longitude": longitude,
      };
}

class SalientFeature {
  SalientFeature({
    required this.id,
    required this.featureText,
    this.itemType,
  });

  int id;
  String featureText;
  String? itemType;

  factory SalientFeature.fromJson(Map<String, dynamic> json) => SalientFeature(
        id: json["id"],
        featureText: json["feature_text"],
        itemType: json["item_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "feature_text": featureText,
        "item_type": itemType,
      };
}

class Availability {
  Availability({
    required this.from,
    required this.to,
  });

  DateTime from;
  DateTime to;

  factory Availability.fromJson(Map<String, dynamic> json) => Availability(
        from: DateTime.parse(json["from"]),
        to: DateTime.parse(json["to"]),
      );

  Map<String, dynamic> toJson() => {
        "from":
            "${from.year.toString().padLeft(4, '0')}-${from.month.toString().padLeft(2, '0')}-${from.day.toString().padLeft(2, '0')}",
        "to":
            "${to.year.toString().padLeft(4, '0')}-${to.month.toString().padLeft(2, '0')}-${to.day.toString().padLeft(2, '0')}",
      };
}
