/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

CheckoutResponseModel checkoutResponseModelFromJson(String str) =>
    CheckoutResponseModel.fromJson(json.decode(str));

String checkoutResponseModelToJson(CheckoutResponseModel data) =>
    json.encode(data.toJson());

class CheckoutResponseModel {
  CheckoutResponseModel({
    this.data,
    required this.message,
    this.requiredAmount,
    this.currentBalance,
  });

  Data? data;
  String message;
  double? requiredAmount;
  double? currentBalance;

  factory CheckoutResponseModel.fromJson(Map<dynamic, dynamic> json) =>
      CheckoutResponseModel(
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
        message: json["message"],
        requiredAmount: json["required_amount"] != null
            ? double.parse(json["required_amount"].toString())
            : null,
        currentBalance: json["current_balance"] != null
            ? double.parse(json["current_balance"].toString())
            : null,
      );

  Map<dynamic, dynamic> toJson() => {
        "data": data?.toJson(),
        "message": message,
        "required_amount": requiredAmount,
        "current_balance": currentBalance,
      };
}

class Data {
  Data({
    required this.completeOrderId,
    required this.receiptNo,
    required this.totalAmount,
    required this.iqOrderId,
  });

  int completeOrderId;
  int receiptNo;
  int totalAmount;
  int iqOrderId;

  factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        completeOrderId: json["complete_order_id"],
        receiptNo: json["receipt_no"],
        totalAmount: json["total_amount"],
        iqOrderId: json["iq_order_id"],
      );

  Map<dynamic, dynamic> toJson() => {
        "complete_order_id": completeOrderId,
        "receipt_no": receiptNo,
        "total_amount": totalAmount,
        "iq_order_id": iqOrderId,
      };
}
