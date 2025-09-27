class SalientFeatureRequestModel {
  final String feature_text;
  final String item_type;
  final String item_id;

  SalientFeatureRequestModel({
    required this.feature_text,
    required this.item_type,
    required this.item_id,
  });

  @override
  String toString() {
    return 'SalientFeatureRequestModel(feature_text: $feature_text, item_type: $item_type, item_id: $item_id)';
  }
}
