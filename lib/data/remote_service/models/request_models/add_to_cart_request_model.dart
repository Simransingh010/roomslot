class AddToCartRequestModel {
  final int item_id;
  final String type;
  final int quantity;
  final double price;

  AddToCartRequestModel({
    required this.item_id,
    required this.type,
    required this.quantity,
    required this.price,
  });

  @override
  String toString() {
    return 'AddToCartRequestModel(item_id: $item_id, type: $type, quantity: $quantity, price: $price,)';
  }
}
