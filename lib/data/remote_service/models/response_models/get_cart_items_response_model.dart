/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

GetCartItemsResponseModel getCartItemsResponseModelFromJson(String str) =>
    GetCartItemsResponseModel.fromJson(json.decode(str));

String getCartItemsResponseModelToJson(GetCartItemsResponseModel data) =>
    json.encode(data.toJson());

class GetCartItemsResponseModel {
  GetCartItemsResponseModel({
    required this.cartSubtotal,
    required this.cartTotal,
    required this.cartItems,
    required this.cartDiscount,
    required this.message,
    required this.status,
  });

  int cartSubtotal;
  int cartTotal;
  List<CartItem> cartItems;
  int cartDiscount;
  String message;
  String status;

  factory GetCartItemsResponseModel.fromJson(Map<dynamic, dynamic> json) {
    // Convert cart_items map to list
    final cartItemsMap = json["cart_items"] as Map<String, dynamic>;
    final cartItemsList = cartItemsMap.entries.map((entry) {
      return CartItem.fromJson(entry.value as Map<String, dynamic>);
    }).toList();

    return GetCartItemsResponseModel(
      cartSubtotal: json["cart_subtotal"],
      cartTotal: json["cart_total"],
      cartItems: cartItemsList,
      cartDiscount: json["cart_discount"],
      message: json["message"],
      status: json["status"],
    );
  }

  Map<dynamic, dynamic> toJson() => {
        "cart_subtotal": cartSubtotal,
        "cart_total": cartTotal,
        "cart_items": List<dynamic>.from(cartItems.map((x) => x.toJson())),
        "cart_discount": cartDiscount,
        "message": message,
        "status": status,
      };
}

class CartItem {
  CartItem({
    required this.cartId,
    required this.quantity,
    required this.updatedAt,
    required this.itemId,
    required this.itemDetails,
    required this.itemType,
    required this.price,
    required this.discountPrice,
    required this.createdAt,
    required this.id,
    this.duration,
    this.image,
  });

  int cartId;
  int quantity;
  DateTime updatedAt;
  int itemId;
  ItemDetails itemDetails;
  String itemType;
  int price;
  int discountPrice;
  DateTime createdAt;
  int id;
  Duration? duration;
  String? image;

  factory CartItem.fromJson(Map<dynamic, dynamic> json) => CartItem(
        cartId: json["cart_id"],
        quantity: json["quantity"],
        updatedAt: DateTime.parse(json["updated_at"]),
        itemId: json["item_id"],
        itemDetails: ItemDetails.fromJson(json["item_details"]),
        itemType: json["item_type"],
        price: json["price"],
        discountPrice: json["discount_price"],
        createdAt: DateTime.parse(json["created_at"]),
        id: json["id"],
        image: json["image"],
        duration: json["duration"] != null
            ? Duration(days: json["duration"]["days"])
            : null,
      );

  Map<dynamic, dynamic> toJson() => {
        "cart_id": cartId,
        "quantity": quantity,
        "updated_at": updatedAt.toIso8601String(),
        "item_id": itemId,
        "item_details": itemDetails.toJson(),
        "item_type": itemType,
        "price": price,
        "discount_price": discountPrice,
        "created_at": createdAt.toIso8601String(),
        "id": id,
        "duration": duration,
        "image": image,
      };
}

class ItemDetails {
  ItemDetails({
    this.area,
    this.image,
    required this.name,
    this.width,
    this.length,
    required this.location,
    this.duration,
    this.availableFrom,
    this.availableTo,
    this.availabilityStatus,
    this.id,
    this.description,
    this.specifications,
    this.bookingPeriod,
  });

  String? area;
  String? image;
  String name;
  String? width;
  String? length;
  String location;
  Duration? duration;
  String? availableFrom;
  String? availableTo;
  AvailabilityStatus? availabilityStatus;
  int? id;
  String? description;
  Specifications? specifications;
  BookingPeriod? bookingPeriod;

  factory ItemDetails.fromJson(Map<dynamic, dynamic> json) => ItemDetails(
        area: json["specifications"]?["area"]?.toString(),
        image: json["image"],
        name: json["name"] ?? 'Unknown Item',
        width: json["specifications"]?["width"]?.toString(),
        length: json["specifications"]?["length"]?.toString(),
        location: json["location"] ?? 'Unknown Location',
        duration: json["duration"] != null
            ? Duration(days: json["duration"]["days"])
            : null,
        availableFrom: json["booking_period"]?["available_from"],
        availableTo: json["booking_period"]?["available_to"],
        availabilityStatus: json["availability_status"] != null
            ? AvailabilityStatus.fromJson(json["availability_status"])
            : null,
        id: json["id"],
        description: json["description"],
        specifications: json["specifications"] != null
            ? Specifications.fromJson(json["specifications"])
            : null,
        bookingPeriod: json["booking_period"] != null
            ? BookingPeriod.fromJson(json["booking_period"])
            : null,
      );

  Map<dynamic, dynamic> toJson() => {
        "area": area,
        "image": image,
        "name": name,
        "width": width,
        "length": length,
        "location": location,
        "duration": duration,
        "available_from": availableFrom,
        "available_to": availableTo,
        "availability_status": availabilityStatus?.toJson(),
        "id": id,
        "description": description,
        "specifications": specifications?.toJson(),
        "booking_period": bookingPeriod?.toJson(),
      };
}

class Specifications {
  final String? width;
  final String? length;
  final String? area;
  final String? type;
  final String? orientation;

  Specifications({
    this.width,
    this.length,
    this.area,
    this.type,
    this.orientation,
  });

  factory Specifications.fromJson(Map<dynamic, dynamic> json) => Specifications(
        width: json["width"]?.toString(),
        length: json["length"]?.toString(),
        area: json["area"]?.toString(),
        type: json["type"],
        orientation: json["orientation"],
      );

  Map<dynamic, dynamic> toJson() => {
        "width": width,
        "length": length,
        "area": area,
        "type": type,
        "orientation": orientation,
      };
}

class BookingPeriod {
  final String availableFrom;
  final String availableTo;

  BookingPeriod({
    required this.availableFrom,
    required this.availableTo,
  });

  factory BookingPeriod.fromJson(Map<dynamic, dynamic> json) => BookingPeriod(
        availableFrom: json["available_from"],
        availableTo: json["available_to"],
      );

  Map<dynamic, dynamic> toJson() => {
        "available_from": availableFrom,
        "available_to": availableTo,
      };
}

class AvailabilityStatus {
  final bool isAvailable;
  final String nextAvailableDate;
  final int minimumBookingDays;

  AvailabilityStatus({
    required this.isAvailable,
    required this.nextAvailableDate,
    required this.minimumBookingDays,
  });

  factory AvailabilityStatus.fromJson(Map<dynamic, dynamic> json) =>
      AvailabilityStatus(
        isAvailable: json["is_available"],
        nextAvailableDate: json["next_available_date"],
        minimumBookingDays: json["minimum_booking_days"],
      );

  Map<dynamic, dynamic> toJson() => {
        "is_available": isAvailable,
        "next_available_date": nextAvailableDate,
        "minimum_booking_days": minimumBookingDays,
      };
}
