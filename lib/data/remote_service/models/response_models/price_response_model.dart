/// message : "Price setting created successfully"
/// data : {"item_type":"explore_led_screen","no_month":"3","price":"1000.56","updated_at":"2024-08-07 09:35:33","created_at":"2024-08-07 09:35:33","id":35}
/// stage : "step 4 done successfully"

class PriceResponseModel {
  PriceResponseModel({
    String? message,
    Data? data,
    String? stage,
  }) {
    _message = message;
    _data = data;
    _stage = stage;
  }

  PriceResponseModel.fromJson(dynamic json) {
    _message = json['message'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _stage = json['stage'];
  }
  String? _message;
  Data? _data;
  String? _stage;
  PriceResponseModel copyWith({
    String? message,
    Data? data,
    String? stage,
  }) =>
      PriceResponseModel(
        message: message ?? _message,
        data: data ?? _data,
        stage: stage ?? _stage,
      );
  String? get message => _message;
  Data? get data => _data;
  String? get stage => _stage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['stage'] = _stage;
    return map;
  }
}

/// item_type : "explore_led_screen"
/// no_month : "3"
/// price : "1000.56"
/// updated_at : "2024-08-07 09:35:33"
/// created_at : "2024-08-07 09:35:33"
/// id : 35

class Data {
  Data({
    String? itemType,
    String? ledScreenId,
    String? noMonth,
    dynamic price,
    String? updatedAt,
    String? createdAt,
    int? id, // Changed from num? to int?
  }) {
    _itemType = itemType;
    _ledScreenId = ledScreenId;
    _noMonth = noMonth;
    _price = price;
    _updatedAt = updatedAt;
    _createdAt = createdAt;
    _id = id;
  }

  Data.fromJson(dynamic json) {
    _itemType = json['item_type'];
    _ledScreenId = json['led_screen_id'];
    _noMonth = json['no_month'];
    _price = json['price'];
    _updatedAt = json['updated_at'];
    _createdAt = json['created_at'];
    _id = json['id'];
  }

  String? _itemType;
  String? _ledScreenId;
  String? _noMonth;
  dynamic _price;
  String? _updatedAt;
  String? _createdAt;
  int? _id;

  Data copyWith({
    String? itemType,
    String? ledScreenId,
    String? noMonth,
    dynamic price,
    String? updatedAt,
    String? createdAt,
    int? id,
  }) =>
      Data(
        itemType: itemType ?? _itemType,
        ledScreenId: ledScreenId ?? _ledScreenId,
        noMonth: noMonth ?? _noMonth,
        price: price ?? _price,
        updatedAt: updatedAt ?? _updatedAt,
        createdAt: createdAt ?? _createdAt,
        id: id ?? _id,
      );

  String? get itemType => _itemType;
  String? get ledScreenId => _ledScreenId;
  String? get noMonth => _noMonth;
  dynamic get price => _price;
  String? get updatedAt => _updatedAt;
  String? get createdAt => _createdAt;
  int? get id => _id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['item_type'] = _itemType;
    map['led_screen_id'] = _ledScreenId;
    map['no_month'] = _noMonth;
    map['price'] = _price;
    map['updated_at'] = _updatedAt;
    map['created_at'] = _createdAt;
    map['id'] = _id;
    return map;
  }
}
