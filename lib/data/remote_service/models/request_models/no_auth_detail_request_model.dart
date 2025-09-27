class NoAuthDetailRequestModel {
  final String item_type;
  final String item_id;

  NoAuthDetailRequestModel({
    required this.item_type,
    required this.item_id,
  });

  @override
  String toString() {
    return 'NoAuthDetailRequestModel(item_type: $item_type, item_id: $item_id)';
  }
}
