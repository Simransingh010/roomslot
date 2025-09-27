/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

UpdateCartResponseModel updateCartResponseModelFromJson(String str) =>
    UpdateCartResponseModel.fromJson(json.decode(str));

String updateCartResponseModelToJson(UpdateCartResponseModel data) =>
    json.encode(data.toJson());

class UpdateCartResponseModel {
  UpdateCartResponseModel({
    this.cartSubtotal,
    this.cartTotal,
    this.cartItems,
    this.cartDiscount,
    this.message,
    this.status,
  });

  int? cartSubtotal;
  int? cartTotal;
  List<CartItem>? cartItems;
  int? cartDiscount;
  String? message;
  String? status;

  factory UpdateCartResponseModel.fromJson(Map<String, dynamic> json) =>
      UpdateCartResponseModel(
        cartSubtotal: json["cart_subtotal"],
        cartTotal: json["cart_total"],
        cartItems: json["cart_items"] == null
            ? []
            : List<CartItem>.from(
                json["cart_items"].map((x) => CartItem.fromJson(x))),
        cartDiscount: json["cart_discount"],
        message: json["message"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "cart_subtotal": cartSubtotal,
        "cart_total": cartTotal,
        "cart_items": cartItems == null
            ? []
            : List<dynamic>.from(cartItems!.map((x) => x.toJson())),
        "cart_discount": cartDiscount,
        "message": message,
        "status": status,
      };
}

class CartItem {
  CartItem({
    this.cartId,
    this.quantity,
    this.updatedAt,
    this.itemId,
    this.itemDetails,
    this.itemType,
    this.price,
    this.discountPrice,
    this.createdAt,
    this.id,
  });

  int? cartId;
  int? quantity;
  DateTime? updatedAt;
  int? itemId;
  ItemDetails? itemDetails;
  String? itemType;
  int? price;
  int? discountPrice;
  DateTime? createdAt;
  int? id;

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        cartId: json["cart_id"],
        quantity: json["quantity"],
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
        itemId: json["item_id"],
        itemDetails: json["item_details"] == null
            ? null
            : ItemDetails.fromJson(json["item_details"]),
        itemType: json["item_type"],
        price: json["price"],
        discountPrice: json["discount_price"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "cart_id": cartId,
        "quantity": quantity,
        "updated_at": updatedAt?.toIso8601String(),
        "item_id": itemId,
        "item_details": itemDetails?.toJson(),
        "item_type": itemType,
        "price": price,
        "discount_price": discountPrice,
        "created_at": createdAt?.toIso8601String(),
        "id": id,
      };
}

class ItemDetails {
  ItemDetails({
    this.name,
    this.location,
  });

  String? name;
  String? location;

  factory ItemDetails.fromJson(Map<String, dynamic> json) => ItemDetails(
        name: json["name"],
        location: json["location"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "location": location,
      };
}
