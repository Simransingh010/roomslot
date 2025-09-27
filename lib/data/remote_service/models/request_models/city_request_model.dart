class CityRequestModel{
  CityRequestModel({
    String? districtId,
}){
    _districtId = districtId;
  }

  CityRequestModel.fromJson(dynamic json){
    _districtId = json['district_id'];
  }

  String? _districtId;

  CityRequestModel copyWith({
  String? districtId,
}) =>
      CityRequestModel(
        districtId: districtId ?? _districtId,
      );

  String? get districtId => _districtId;

  Map<String, dynamic> toJson(){
    final map = <String, dynamic>{};
    map['district_id'] = _districtId;
    return map;
  }

}