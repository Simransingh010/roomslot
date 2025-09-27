

class PriceRequestModel {
  PriceRequestModel({
    String? itemType,
    String? itemId,
    String? noMonth,
    String? price,
    String? keepPremium,
    String? sellPackageOnly,
  }) {
    _itemType = itemType;
    _itemId = itemId;
    _noMonth = noMonth;
    _price = price;
    _keepPremium = keepPremium;
    _sellPackageOnly = sellPackageOnly;
  }

  PriceRequestModel.fromJson(dynamic json) {
    _itemType = json['item_type'];
    _itemId = json['item_id'];
    _noMonth = json['no_month'];
    _price = json['price'];
    _keepPremium = json['keep_premium'];
    _sellPackageOnly = json['sell_package_only'];
  }

  String? _itemType;
  String? _itemId;
  String? _noMonth;
  String? _price;
  String? _keepPremium;
  String? _sellPackageOnly;

  PriceRequestModel copyWith({
    String? itemType,
    String? itemId,
    String? noMonth,
    String? price,
    String? keepPremium,
    String? sellPackageOnly,
  }) =>
      PriceRequestModel(
        itemType: itemType ?? _itemType,
        itemId: itemId ?? _itemId,
        noMonth: noMonth ?? _noMonth,
        price: price ?? _price,
        keepPremium: keepPremium ?? _keepPremium,
        sellPackageOnly: sellPackageOnly ?? _sellPackageOnly,
      );

  String? get itemType => _itemType;
  String? get itemId => _itemId;
  String? get noMonth => _noMonth;
  String? get price => _price;
  String? get keepPremium => _keepPremium;
  String? get sellPackageOnly => _sellPackageOnly;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['item_type'] = _itemType;
    map['item_id'] = _itemId;
    map['no_month'] = _noMonth;
    map['price'] = _price;
    map['keep_premium'] = _keepPremium;
    map['sell_package_only'] = _sellPackageOnly;
    return map;
  }
}
