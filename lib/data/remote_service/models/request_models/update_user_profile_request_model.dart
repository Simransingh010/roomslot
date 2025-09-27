class UpdateUserProfileRequestModel {
  final String? address;
  final int? cityId;
  final int? districtId;
  final int? stateId;
  final String? gender;
  final String? dateOfBirth;
  final String? photo;
  final String? adharCard;

  UpdateUserProfileRequestModel({
    this.address,
    this.cityId,
    this.districtId,
    this.stateId,
    this.gender,
    this.dateOfBirth,
    this.photo,
    this.adharCard,
  });

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'cityId': cityId,
      'districtId': districtId,
      'stateId': stateId,
      'gender': gender,
      'dateOfBirth': dateOfBirth,
      'photo': photo,
      'adharCard': adharCard,
    }..removeWhere((key, value) => value == null);
  }
}
