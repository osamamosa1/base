class PaymentIntentInputModel {
  final String amount;
  final String currency;
  final String cusomerId;

  PaymentIntentInputModel(
      {
        required this.cusomerId,
        required this.amount, required this.currency});

  toJson() {
    return {
      'amount': '${int.parse(amount)*100}',
      'currency': currency,
      'customer': cusomerId
    };
  }
}
