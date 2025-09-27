class DetailScreenRequestModel {
  final int item_id;
  final String type;

  DetailScreenRequestModel({
    required this.item_id,
    required this.type,
  });

  @override
  String toString() {
    return 'DetailScreenRequestModel(item_id: $item_id, type: $type)';
  }
}
