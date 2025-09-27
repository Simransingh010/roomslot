class AddLedRequestModel {
  final String title;
  final String widthSize;
  final String lengthSize;
  final String areaSqft;
  final String serviceLocation;
  final String longitude;
  final String latitude;

  final String stateId;
  final String districtId;
  final String cityId;

  AddLedRequestModel({
    required this.title,
    required this.widthSize,
    required this.lengthSize,
    required this.areaSqft,
    required this.serviceLocation,
    required this.longitude,
    required this.latitude,
    required this.stateId,
    required this.districtId,
    required this.cityId,
  });

  @override
  String toString() {
    return 'AddLedRequestModel(title: $title, widthSize: $widthSize, lengthSize: $lengthSize, areaSqft: $areaSqft, serviceLocation: $serviceLocation, longitude: $longitude, latitude: $latitude,  stateId: $stateId, districtId: $districtId, cityId: $cityId,)';
  }
}
