class UpdateCartRequestModel {
  final String cartItemId;
  final String action;

  UpdateCartRequestModel({
    required this.cartItemId,
    required this.action,
  });

  Map<String, dynamic> toJson() => {
        'cart_item_id': cartItemId,
        'action': action,
      };
}
