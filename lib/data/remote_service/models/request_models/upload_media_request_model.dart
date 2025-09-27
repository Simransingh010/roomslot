class UploadMediaRequestModel {
  final String itemId;
  final String itemType;
  final String relatedImages;

  UploadMediaRequestModel({
    required this.itemId,
    required this.itemType,
    required this.relatedImages,
  });

  @override
  String toString() {
    return 'UploadMediaRequestModel(itemId: $itemId, itemType: $itemType, relatedImages: $relatedImages)';
  }
}