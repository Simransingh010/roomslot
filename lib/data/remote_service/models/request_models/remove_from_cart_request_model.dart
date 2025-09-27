class RemoveCartRequestModel {
  String cart_item_id;

  RemoveCartRequestModel({
    required this.cart_item_id,
  });

  @override
  String toString() {
    return 'LoginScreenRequestModel(cart_item_id: $cart_item_id)';
  }
}
