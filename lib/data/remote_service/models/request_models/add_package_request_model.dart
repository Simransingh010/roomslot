class AddPackageRequestModel {
  final String name;
  final String inactive;
  final String keep_premium;
  final String approved;
  final String state_id;
  final String district_id;
  final String city_id;
  final String is_recommended;
  final String status;

  AddPackageRequestModel({
    required this.name,
    required this.inactive,
    required this.keep_premium,
    required this.approved,
    required this.state_id,
    required this.district_id,
    required this.city_id,
    required this.is_recommended,
    required this.status,
  });

  @override
  String toString() {
    return 'AddPackageRequestModel(name: $name, inactive: $inactive, keep_premium: $keep_premium, approved: $approved, state_id: $state_id, district_id: $district_id, city_id: $city_id, is_recommended: $is_recommended, status: $status)';
  }
}
