class CheckoutRequestModel {
  final String payment_method;
  final String cart_id;

  CheckoutRequestModel({
    required this.payment_method,
    required this.cart_id,
  });

  @override
  String toString() {
    return 'CheckoutRequestModel(payment_method: $payment_method, cart_id: $cart_id)';
  }
}
