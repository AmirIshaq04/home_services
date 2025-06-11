class CreatePaymentIntentModel {
  final String amount;
  final String userId;
  final String providerId;
  final String paymentethodId;
  CreatePaymentIntentModel(
      {required this.amount,
      required this.paymentethodId,
      required this.providerId,
      required this.userId});

  toJson() => {
        "amount": amount,
        "userId": userId,
        "providerId": providerId,
        "paymentethodId": paymentethodId,
      };
}
