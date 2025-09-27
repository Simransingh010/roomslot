/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

AddToCartResponseModel addToCartResponseModelFromJson(String str) =>
    AddToCartResponseModel.fromJson(json.decode(str));

String addToCartResponseModelToJson(AddToCartResponseModel data) =>
    json.encode(data.toJson());

class AddToCartResponseModel {
  AddToCartResponseModel({
    this.message,
    this.status,
    this.cartItem,
  });

  String? message;
  String? status;
  CartItem? cartItem;

  factory AddToCartResponseModel.fromJson(Map<dynamic, dynamic> json) =>
      AddToCartResponseModel(
        message: json["message"],
        status: json["status"],
        cartItem: json["cart_item"] != null
            ? CartItem.fromJson(json["cart_item"])
            : null,
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
        "cart_item": cartItem?.toJson(),
      };
}

class CartItem {
  CartItem({
    this.cartId,
    this.ledScreenId,
    this.quantity,
    this.updatedAt,
    this.itemType,
    this.price,
    this.discountPrice,
    this.createdAt,
    this.id,
  });

  int? cartId;
  String? ledScreenId;
  int? quantity;
  DateTime? updatedAt;
  String? itemType;
  int? price;
  int? discountPrice;
  DateTime? createdAt;
  int? id;

  factory CartItem.fromJson(Map<dynamic, dynamic> json) => CartItem(
        cartId: json["cart_id"],
        ledScreenId: json["led_screen_id"]?.toString(),
        quantity: json["quantity"],
        updatedAt: json["updated_at"] != null
            ? DateTime.parse(json["updated_at"])
            : null,
        itemType: json["item_type"],
        price: json["price"],
        discountPrice: json["discount_price"],
        createdAt: json["created_at"] != null
            ? DateTime.parse(json["created_at"])
            : null,
        id: json["id"],
      );

  Map<dynamic, dynamic> toJson() => {
        "cart_id": cartId,
        "led_screen_id": ledScreenId,
        "quantity": quantity,
        "updated_at": updatedAt?.toIso8601String(),
        "item_type": itemType,
        "price": price,
        "discount_price": discountPrice,
        "created_at": createdAt?.toIso8601String(),
        "id": id,
      };
}
