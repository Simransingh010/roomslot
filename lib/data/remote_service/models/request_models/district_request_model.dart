class DistrictRequestModel{
  DistrictRequestModel({
    String? stateId,
  }){
    _stateId = stateId;
  }

  DistrictRequestModel.fromJson(dynamic json){
    _stateId = json['state_id'];
  }

  String? _stateId;

  DistrictRequestModel copyWith({
    String? stateId,
  }) =>
      DistrictRequestModel(
        stateId: stateId ?? _stateId,
      );

  String? get stateId => _stateId;

  Map<String, dynamic> toJson(){
    final map = <String, dynamic>{};
    map['state_id'] = _stateId;
    return map;
  }

}