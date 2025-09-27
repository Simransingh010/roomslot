class AddFavouriteRequestModel {
  final String itemType;
  final String itemId;

  AddFavouriteRequestModel({
    required this.itemType,
    required this.itemId, 
  });

  @override
  String toString() {
    return 'AddFavouriteRequestModel(itemType: $itemType, itemId: $itemId)';
  }
}