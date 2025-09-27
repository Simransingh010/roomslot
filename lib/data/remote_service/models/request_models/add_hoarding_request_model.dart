class AddHoardingRequestModel {
  final String title;
  final String type;
  final String width_size;
  final String length_size;
  final String area_sqft;
  final String service_location;
  final String longitude;
  final String latitude;
  final String state_id;
  final String district_id;
  final String city_id;

  AddHoardingRequestModel({
    required this.title,
    required this.type,
    required this.width_size,
    required this.length_size,
    required this.area_sqft,
    required this.service_location,
    required this.longitude,
    required this.latitude,
    required this.state_id,
    required this.district_id,
    required this.city_id,
  });

  @override
  String toString() {
    return 'AddHoardingRequestModel(title: $title, type: $type, width_size: $width_size, length_size: $length_size, area_sqft: $area_sqft, service_location: $service_location, longitude: $longitude, latitude: $latitude, state_id: $state_id, district_id: $district_id, city_id: $city_id)';
  }
}
