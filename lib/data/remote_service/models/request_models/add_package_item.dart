class AddPackageItemRequestModel {
  final String package_id;
  final String item_type;
  final String item_id;

  AddPackageItemRequestModel({
    required this.package_id,
    required this.item_type,
    required this.item_id,
  });

  @override
  String toString() {
    return 'AddPackageItemRequestModel(package_id: $package_id, item_type: $item_type, item_id: $item_id)';
  }
}