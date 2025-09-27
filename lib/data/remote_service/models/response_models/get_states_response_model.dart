/// success : true
/// message : "States retrieved successfully"
/// data : [{"id":1,"name":"Andaman and Nicobar Islands"},{"id":2,"name":"Andhra Pradesh"},{"id":3,"name":"Arunachal Pradesh"},{"id":4,"name":"Assam"},{"id":5,"name":"Bihar"},{"id":6,"name":"Chhattisgarh"},{"id":7,"name":"Delhi"},{"id":8,"name":"Goa"},{"id":9,"name":"Gujarat"},{"id":10,"name":"Haryana"},{"id":11,"name":"Himachal Pradesh"},{"id":12,"name":"Jammu and Kashmir"},{"id":13,"name":"Jharkhand"},{"id":14,"name":"Karnataka"},{"id":15,"name":"Kerala"},{"id":16,"name":"Ladakh"},{"id":17,"name":"Lakshadweep"},{"id":18,"name":"Madhya Pradesh"},{"id":19,"name":"Maharashtra"},{"id":20,"name":"Manipur"},{"id":21,"name":"Meghalaya"},{"id":22,"name":"Mizoram"},{"id":23,"name":"Nagaland"},{"id":24,"name":"Odisha"},{"id":25,"name":"Puducherry"},{"id":26,"name":"Punjab"},{"id":27,"name":"Rajasthan"},{"id":28,"name":"Sikkim"},{"id":29,"name":"Tamil Nadu"},{"id":30,"name":"Telangana"},{"id":31,"name":"Dadra and Nagar Haveli and Daman and Diu"},{"id":32,"name":"Tripura"},{"id":33,"name":"Uttar Pradesh"},{"id":34,"name":"Uttarakhand"},{"id":35,"name":"West Bengal"},{"id":36,"name":"Chandigarh"}]

class GetStatesResponseModel {
  GetStatesResponseModel({
      bool? success, 
      String? message, 
      List<Data>? data,}){
    _success = success;
    _message = message;
    _data = data;
}

  GetStatesResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(Data.fromJson(v));
      });
    }
  }
  bool? _success;
  String? _message;
  List<Data>? _data;
GetStatesResponseModel copyWith({  bool? success,
  String? message,
  List<Data>? data,
}) => GetStatesResponseModel(  success: success ?? _success,
  message: message ?? _message,
  data: data ?? _data,
);
  bool? get success => _success;
  String? get message => _message;
  List<Data>? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 1
/// name : "Andaman and Nicobar Islands"

class Data {
  Data({
      num? id, 
      String? name,}){
    _id = id;
    _name = name;
}

  Data.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
  }
  num? _id;
  String? _name;
Data copyWith({  num? id,
  String? name,
}) => Data(  id: id ?? _id,
  name: name ?? _name,
);
  num? get id => _id;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    return map;
  }

}