/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

DetailScreenResponseModel detailScreenResponseModelFromJson(String str) =>
    DetailScreenResponseModel.fromJson(json.decode(str));

String detailScreenResponseModelToJson(DetailScreenResponseModel data) =>
    json.encode(data.toJson());

class DetailScreenResponseModel {
  DetailScreenResponseModel({
    this.status,
    this.data,
  });

  String? status;
  DetailData? data;

  factory DetailScreenResponseModel.fromJson(Map<String, dynamic> json) =>
      DetailScreenResponseModel(
        status: json["status"],
        data: json["data"] != null ? DetailData.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
      };
}

class DetailData {
  DetailData({
    this.id,
    this.title,
    this.description,
    this.serviceLocation,
    this.dimensions,
    this.price,
    this.priceSettings,
    this.images,
    this.location,
    this.salientFeatures,
    this.availability,
    this.isInCart,
    bool? isInFavorites,
    this.itemType,
  }) {
    _isInFavorites = isInFavorites;
  }

  int? id;
  String? title;
  String? description;
  String? serviceLocation;
  Dimensions? dimensions;
  int? price;
  PriceSettings? priceSettings;
  List<ImageData>? images;
  Location? location;
  List<SalientFeature>? salientFeatures;
  Availability? availability;
  bool? isInCart;
  bool? _isInFavorites;
  String? itemType;

  bool? get isInFavorites => _isInFavorites;
  set isInFavorites(bool? value) {
    _isInFavorites = value;
  }

  bool? get isFavourite => _isInFavorites;
  set isFavourite(bool? value) {
    _isInFavorites = value;
  }

  factory DetailData.fromJson(Map<String, dynamic> json) => DetailData(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        serviceLocation: json["service_location"],
        dimensions: json["dimensions"] != null
            ? Dimensions.fromJson(json["dimensions"])
            : null,
        price: json["price"],
        priceSettings: json["price_settings"] != null
            ? PriceSettings.fromJson(json["price_settings"])
            : null,
        images: json["images"] != null
            ? List<ImageData>.from(
                json["images"].map((x) => ImageData.fromJson(x)))
            : null,
        location: json["location"] != null
            ? Location.fromJson(json["location"])
            : null,
        salientFeatures: json["salient_features"] != null
            ? List<SalientFeature>.from(
                json["salient_features"].map((x) => SalientFeature.fromJson(x)))
            : null,
        availability: json["availability"] != null
            ? Availability.fromJson(json["availability"])
            : null,
        isInCart: json["is_in_cart"],
        isInFavorites: json["is_in_favorites"],
        itemType: json["item_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "service_location": serviceLocation,
        "dimensions": dimensions?.toJson(),
        "price": price,
        "price_settings": priceSettings?.toJson(),
        "images": images != null
            ? List<dynamic>.from(images!.map((x) => x.toJson()))
            : null,
        "location": location?.toJson(),
        "salient_features": salientFeatures != null
            ? List<dynamic>.from(salientFeatures!.map((x) => x.toJson()))
            : null,
        "availability": availability?.toJson(),
        "is_in_cart": isInCart,
        "is_in_favorites": _isInFavorites,
        "item_type": itemType,
      };
}

class Dimensions {
  Dimensions({
    this.width,
    this.length,
    this.areaSqft,
  });

  String? width;
  String? length;
  String? areaSqft;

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
    this.id,
    this.noMonth,
    this.price,
  });

  int? id;
  int? noMonth;
  int? price;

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
    this.id,
    this.name,
    this.url,
  });

  int? id;
  String? name;
  String? url;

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
    this.state,
    this.district,
    this.city,
    this.latitude,
    this.longitude,
  });

  String? state;
  String? district;
  String? city;
  String? latitude;
  String? longitude;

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
    this.id,
    this.featureText,
    this.itemType,
  });

  int? id;
  String? featureText;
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
    this.from,
    this.to,
  });

  String? from;
  String? to;

  factory Availability.fromJson(Map<String, dynamic> json) => Availability(
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "from": from,
        "to": to,
      };
}
